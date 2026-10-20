/* FONCTIONS REGULARISATION */
/*
 * TODO :
 * 	- regul, point de situation :
 * 		pour tout bien avec charges recuperables.
 * 			pour toutes les locatins en cours / actives ( 1 - sans regul terminale, 2 - date fin bail non null et charges_est_cloture = false )
 * 				calculer regul, mais [ sans conserver le resultat ]
 * 				
 * LISTE :
 * 
 * 		regularisation_est_presente
 * 		regularisations_pertinentes
 * 		regularisation_est_pertinente
 * 		regularisation_obtenir_derniere_date
 * 		regularisation_lister
 * 		regularisation_lire_infos
 * 		regularisation_lire_lignes
 * 		regularisation_estimer_encours
 * 		regularisation_est_cloturable
 * 		regularisation_precondition_calcul
 * 		regularisation_creer
 * 		regularisation_moteur_de_calcul
 * 		regularisation_date_optimale_cloture
 * 
 * 		regularisation_calcluer_TEOM
 *  		
 */
DROP FUNCTION IF EXISTS regularisation_calcluer_TEOM;
CREATE OR REPLACE FUNCTION regularisation_calcluer_TEOM( location_id integer )
RETURNS money AS
$$
declare
	date_debut_bail date; 
	date_fin_bail date;
	ratio_annuite numeric( 10, 2 );
	bien_id int = ( select location_obtenir_bien( location_id ) );
	actif_nb int = ( select count( id ) from actif where fk_bien = bien_id and est_louable );
	TEOM_fraction numeric( 10, 2 ) = ( select config ->> 'TEOM_pourcentage' from bien where id = bien_id );
	TEOM_valeur numeric( 10, 2 ) = ( select montant from charges where fk_type_charge = 8888 and fk_bien = bien_id order by date_emission desc limit 1 );
	TEOM_locataire money;
begin
	raise notice 'FONCTION : regularisation_calcluer_TEOM';
	raise notice 'ID BIEN : %, TEOM fraction : %, TEOM valeur : %', bien_id, TEOM_fraction, TEOM_valeur;

	select lower( periode_occupation ), upper( periode_occupation ) 
	into date_debut_bail, date_fin_bail
	from location
	where id = location_id;

	if date_fin_bail is null then
		raise exception '[ KO ] - DATE FIN BAIL IS NULL. SORTIE.';
	end if;

	ratio_annuite = ( date_fin_bail - date_debut_bail )::numeric / 365;

	TEOM_locataire = ( TEOM_valeur * ( TEOM_fraction / 100 ) ) * ratio_annuite;
	raise notice 'TEOM_locataire : %. TEOM_valeur : %. TEOM_fraction : %. ratio_annuite : %', TEOM_locataire, TEOM_valeur, TEOM_fraction, ratio_annuite; 
	return TEOM_locataire;
end
$$ 
LANGUAGE plpgsql PARALLEL SAFE SET search_path TO primmo SECURITY DEFINER STRICT;
-- SELECT regularisation_calcluer_TEOM( 25 );


DROP FUNCTION IF EXISTS regularisation_est_presente;
CREATE OR REPLACE FUNCTION regularisation_est_presente( location_id integer ) RETURNS boolean 
LANGUAGE SQL PARALLEL SAFE SET search_path TO primmo SECURITY DEFINER STRICT
BEGIN ATOMIC 
	SELECT EXISTS( SELECT count(*) FROM regularisation WHERE fk_location = location_id HAVING count(*) > 0 );
END;

/*
 * Pertinentes si : 
 * 		sont cloturables
 * 		ou
 * 		si regul existe ;
 * 			de nouvelles factures sont dispo
 * 		sinon
 * 			des factures existent, qui sont ultérieurs à la date de début de bail 
 */
DROP FUNCTION IF EXISTS regularisation_est_pertinente;
CREATE OR REPLACE FUNCTION regularisation_est_pertinente( id_location integer, date_regul text default now() )
RETURNS boolean AS
$$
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
	bien_id int;
 BEGIN
	 RAISE notice 'FONCTION : Charges Sont Pertinentes.';
	 bien_id = location_obtenir_bien( id_location );
					

	-- PRECONDITIONS & SORTIES
	 SELECT EXISTS ( SELECT id FROM location WHERE id = id_location ) INTO location_existe ;
	 IF NOT location_existe THEN 
	 	RAISE EXCEPTION '% [ KO ] - Location demandée inexistante.', tab_char;
	 END IF;
	
	 est_cloture = ( SELECT est_charge_cloture FROM location WHERE id = id_location );
	 if est_cloture then 
	 	return false;
	 end if;
	
	 if regularisation_est_cloturable( id_location) then 
	 	RAISE notice '% Charges cloturables, donc pertinentes.', tab_char;
	 	return true;
	 end if;

	
	-- selection de la periode la plus élargie possible des charges disponibles
	periode_charges  = ( select daterange( min( lower( periode ) ), max( upper( periode ) ) ) from charges c inner join bien b on b.id = c.fk_bien where b.id = bien_id );
	
	-- absence de charges
	-- if upper( periode_charges ) - lower( periode_charges ) is null THEN
	if ( upper( periode_charges ) is null AND lower( periode_charges ) is null ) OR ( isempty( periode_charges ) ) THEN
		RAISE notice '% Aucunes charges disponibles. Régularisation non pertinente.', tab_char;
		return false;
	end if;

	-- cas : aucune charge : le daterange n'est pas considéré empty ( isempty returns false ). isempty() returns true when lower = upper and not included ... so same day
	if ( upper( periode_charges ) is null AND lower( periode_charges ) is null ) then 
		periode_charges = daterange( '1900-01-01', '1900-01-01', '[)' );
	end if;
	
	id_regul = ( select max(id) from REGULARISATION where FK_LOCATION = id_location );
	IF id_regul IS NOT NULL THEN
		-- contient au moin un type de charge
		-- pour ceux absents remonter dans les regul eventuellement jusqu'au début du bail
		raise notice '% Regularisation trouvée pour la location : %', id_location, tab_char; 
		raise notice '% Lancement de l''analyse de la situation : Appel de la fonction  regularisation_moteur_de_calcul...', tab_char;
	
		RETURN regularisation_moteur_de_calcul( id_location, 'est_pertinent' );
	else  
		-- pas de régul. On cherche des dates de facture supérieures à la date de début de bail du locataire
		date_debut_bail = ( select lower( PERIODE_OCCUPATION ) from LOCATION where id = id_location );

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
$$ 
STABLE LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STRICT;
-- select regularisation_est_pertinente( 28 );

DROP FUNCTION IF EXISTS regularisation_obtenir_derniere_date( int );
CREATE OR REPLACE FUNCTION regularisation_obtenir_derniere_date( location_id integer )
RETURNS date AS
$$
 declare
  d date;
 begin
 	raise notice 'FONCTION : regularisation_obtenir_derniere_date';

  d = ( select max( ts_date_regularisation ) from regularisation where fk_location = location_id );
  
  if d is null then
    raise warning 'Aucune Régularisation trouvée pour la location : %', location_id;
  end if;
 
  return d;
 end
$$
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STABLE STRICT;


DROP FUNCTION IF EXISTS regularisation_lister( int ) RESTRICT;
CREATE OR REPLACE FUNCTION regularisation_lister( id_bien int ) RETURNS TABLE
( id int, bien_actif text, locataire text, date_regul date, credit_bailleur money, montant_reel_demande money, charges_provisionnees_a_date money, total_individuel money, total_global money, est_soldee boolean )
SET search_path TO primmo SECURITY DEFINER stable STRICT
BEGIN ATOMIC
	SELECT
		r.id as regul_id,
		concat( b.label, ' / ', a.label ),
		concat( p.nom, ' - ', p.prenom ),
		r.ts_date_regularisation::date,
		r.credit_bailleur_sur_provision::money,
		r.montant_reel_demande::money,
		r.total_charges_provisionnees::money,
		r.total_charges_reelles_individuelles::money,
		r.total_charges_reelles_globalles::money,
		r.est_soldee
	FROM
		regularisation r
	INNER JOIN location l ON l.id = r.fk_location
	INNER JOIN personas p ON p.id = l.fk_personas
	INNER JOIN actif a ON a.id = l.fk_actif
	INNER JOIN bien b ON b.id = a.fk_bien
	WHERE b.id = id_bien;
end;
-- SELECT * FROM primmo.regularisation_lister( 1 )

DROP FUNCTION IF EXISTS regularisation_lire_infos( int ) RESTRICT;
CREATE OR REPLACE FUNCTION regularisation_lire_infos( p_id_regularisation int ) 
RETURNS table( Locataire text, bien_label text, actif_label text, Debut_bail date, Fin_bail date, Date_regularisation date, total_charges_provisionnees numeric, total_charges_periode numeric, total_charges_individuelles numeric ,
	total_charges_individuelles_mensuelles numeric, reste_a_charge numeric, caution_versee numeric, Somme_a_rembourser numeric )
SET search_path TO primmo SECURITY DEFINER IMMUTABLE STRICT
BEGIN ATOMIC
	select 
		concat_ws( ' ', p.nom, p.prenom ) as "Intitulé Locataire",
		b.label as "Bien occupé",
		a.label as "Actif Loué",
		lower( l.periode_occupation ) as "Début Bail",
		upper( l.periode_occupation ) as "Fin Bail",
		date( r.ts_date_regularisation ) as "Date Regularisation",
		total_charges_provisionnees as "Provisions Versées",
		total_charges_reelles_globalles as "Charges Globalles Réelles",
		total_charges_reelles_individuelles as "Charges Individuelles Réelles",
		( total_charges_reelles_individuelles / ( 
			EXTRACT( YEAR FROM age( upper( l.periode_occupation ), lower( l.periode_occupation )  )) * 12
 		 + EXTRACT( MONTH FROM age(upper( l.periode_occupation ), lower( l.periode_occupation ) )) ) )::numeric( 10, 2 ) as "Charges Individuelles Mensuelles Réelles",
		total_charges_reelles_individuelles - total_charges_provisionnees as "Reste à Charge",
		montant_caution as "Caution Versée",
		montant_caution - ( total_charges_reelles_individuelles - total_charges_provisionnees ) as "Somme à Rembourser"
	from location l
		inner join personas p on p.id = l.fk_personas
		inner join regularisation r on r.fk_location = l.id
		inner join actif a on l.fk_actif = a.id
		inner join bien b on a.fk_bien = b.id
	where r.id = p_id_regularisation;
END;


DROP FUNCTION IF EXISTS regularisation_lire_lignes( int ) RESTRICT;
CREATE OR REPLACE FUNCTION regularisation_lire_lignes( p_id_regularisation int ) 
RETURNS table( id int, type_charge_label text, type_ligne_regul_label text, total money, total_individuel money, date_arret date, note text )
SET search_path TO primmo SECURITY DEFINER IMMUTABLE STRICT
BEGIN ATOMIC
		select
			l.id,
			tc.label as type_charge,
			lrt.label as type_ligne_regul,
			l.montant_total::money,
			l.montant_individuel::money,
			l.ts_date_arret::date,
			jsonb_pretty( details ) as Infos
		from ligne_regularisation l 
		inner join regularisation r on r.id = l.fk_regularisation
		inner join type_charge tc on tc.id = l.fk_type_charge
		inner join ligne_regularisation_type lrt on lrt.id = l.fk_ligne_regularisation_type
		where r.id = p_id_regularisation;
END;
-- SELECT * FROM primmo.regularisation_lire_lignes( 1 )


-- SSI on a une date de fin de bail pour un locataire donné
-- VRAI, si à la date de fin de bail, toutes les factures sont présentes
-- FAUX sinon
-- TODO : lier les charges aux biens / actifs
DROP FUNCTION IF EXISTS primmo.regularisation_est_cloturable;
CREATE OR REPLACE FUNCTION primmo.regularisation_est_cloturable( id_location integer )
RETURNS boolean AS
$$
 declare
   tab_char TEXT := E'\t';
   mode_cloture text;
   cloturable boolean;
   id_bien int;
   est_cloture boolean;
   date_fin_bail date;
   type_charge_requis int [] := ARRAY[1,2,3];
   nb_type_charge_requis int = cardinality( type_charge_requis ); 
 begin
	 raise notice 'FONCTION : regularisation_est_cloturable';
  
	 est_cloture = ( SELECT est_charge_cloture FROM location AS c WHERE id = id_location );
	 if est_cloture then 
	 	raise notice '% Charges déjà cloturée pour le locataire id : %', tab_char,  id_location;
		return false;
	 end if;

    date_fin_bail = ( select upper( periode_occupation) from location where id = id_location );

  -- la date de fin de bail doit etre incluse dans au moins une période, pour tout type de factures ;
  if date_fin_bail is null then 
		raise notice '% Bail en cours pour le locataire : %', tab_char, id_location; 
		return false;
  else 
		raise notice '% Bail Terminé pour le locataire : %. Fin bail : %', tab_char, id_location, date_fin_bail; 
		-- cloture naturelle :
		id_bien = location_obtenir_bien( id_location );
	    mode_cloture = ( select config -> 'charges_recuperables' ->> 'regularisation_mode_cloture' from bien where id = id_bien );
	
		raise notice '% id_bien : %', tab_char, id_bien; 

		if 'sur_facture' = mode_cloture then
			raise notice '% mode_cloture : SUR FACTURE', tab_char; 	

			if ( select exists( 
			      select 
					count(*) 
				  from charges 
			      where date_fin_bail::date <@ periode::daterange 
			      	and fk_type_charge IN ( select unnest( type_charge_requis ) )
					-- and fk_type_charge = ANY ( type_charge_requis )
			      	having count(*) = nb_type_charge_requis )
		   ) then
		 		raise notice '% Toutes les factures sont disponibles pour le locataire id : %', tab_char, id_location;
				return true;
		    else
				raise notice '% Factures manquantes pour le locataire id : %', tab_char, id_location; 
				return false;
		  	end if;

		elsif 'sur_provision' = mode_cloture then	
			raise notice '% mode_cloture : SUR PROVISION', tab_char; 	
			return true;
		end if; 
		-- TODO ?? : 'SUR INCONNU / Autre méthode de clôture'; 	
	end if;
 end
$$
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STABLE STRICT;
--SELECT regularisation_est_cloturable( 26 );


/*
 * PROXY FUNCTION : Pre Hook pour regularisation_moteur_de_calcul
 * @PARAM - est_reportable : pour tenir compte ou pas d'une date ideale selon les critères du gestionnaire. Uniquement pour les reguls de clôture.
 */


--SELECT regularisation_creer ( 26, true );
DROP FUNCTION IF EXISTS regularisation_creer( int, boolean );
CREATE OR REPLACE FUNCTION regularisation_creer( IN location_id integer, est_reportable boolean DEFAULT false )
RETURNS regularisation_out_type AS
$$
 declare
  date_fin_bail date = ( select date_fin_bail( location_id ) );
  montant_regul numeric := 0;
  date_optimale date;
  cron_job_name text;
  d_o text;
  cron_tpl text; -- = '*/1 * * * *';
  cron_cmd text;
  cron_sub_cmd text;
  cron_job_id bigint;
  msg text;
  val text;
  oResult regularisation_out_type;
 begin
	raise notice 'FONCTION : regularisation_creer ( version standart - pas forfait, de moyenne ... ). %. ', 'nil';

	-- on accepte une date optimale ( selon les critères de PRIMMO )
	date_optimale = ( select regularisation_date_optimale_cloture( location_id ) );

	-- return concat( '("test col ", ' , date_optimale, ' )' )::regularisation_out_type;
	 
-----------
-----------

	-- PRE CONDITIONS & SORTIES ...
	if charges_sont_cloturees( location_id ) then
		raise notice 'CHARGES DEJA CLOTUREES. location : %', location_id; 
		msg = 'CHARGES DEJA CLOTUREES. location : ';
		val = location_id;

		return concat( '( "', msg, '" , "', location_id, '" )' )::regularisation_out_type;
	end if;

	if date_fin_bail is not null then
		raise notice 'Date Fin Bail Connue : %. Returning est_cloturable ?', date_fin_bail; 

		if not regularisation_est_cloturable( location_id ) then
			msg = E'\t Regularisation non cloturable. Pour la location : ';
			val = location_id;

			return concat( '( "', msg, '" , "', location_id, '" )' )::regularisation_out_type;

		end if;
	
		if est_reportable and ( current_date < date_optimale ) then
			-- WHERE MAGIC HAPPENS
			raise notice 'Report activé pour générer la regul sur une date optimale : %', date_optimale;
			cron_job_name = 'regularisation_en_attente_pour_location_id_' || location_id;

			cron_tpl = ( SELECT date_to_cron( date_optimale ) );
			cron_sub_cmd = '-';
--( select format( 'select %I.regularisation_creer_depuis_cron( %L, %L, %L )', current_schema, location_id, cron_job_name ) );
			cron_cmd = ( select format( 'SELECT cron.schedule_in_database( %L, %L, %L, %L )', cron_job_name , cron_tpl, cron_sub_cmd, current_database() ) );
			cron_job_id = ( select dblink_to_pg_cron( cron_cmd ) );

			-- étape obligée pour recup l'id du cron job ( pour un futur altér )
			cron_sub_cmd = ( select format( 'select %I.regularisation_creer_depuis_cron( %L, %L, %L )', current_schema, location_id, cron_job_name, cron_job_id ) );
			cron_cmd = ( select format( 'select cron.alter_job( %L, NULL, %L )', cron_job_id, cron_sub_cmd ) );
			perform dblink_to_pg_cron( cron_cmd );

			raise notice 'crom_tpl : %. cron_cmd : *%. cron_job_id : %.', cron_tpl, cron_tpl, cron_job_id; 
			raise notice '%, %, %, %, %, %', date_optimale, d_o, pg_typeof( d_o ), pg_typeof( oResult.msg ), pg_typeof( oResult.value ), pg_typeof( oResult ) ;

			msg = E'[ REPORT ] - REGULARISATION : Attente de la date optimale ( ' || date_optimale || ' ) pour la location : ' || location_id  || ' .';
			return concat( '( "', msg, '", ', 
						date_optimale::text,  
						' )'
					)::regularisation_out_type;
		end if;
	else
		raise notice 'Bail En Cours. Returning est_pertinente ?'; 

		if not regularisation_est_pertinente( location_id ) then

			msg = 'Régularisation non pertinente. location : ';
			val = location_id;

			return concat( '( "', msg, '" , "', location_id, '" )' )::regularisation_out_type;
		
		end if;
	end if;

	-- Autres Cas : ( est_reportable = true ) && ( est_reportable = false and ( current_date >= date_optimale ) ) ... YES - WE - GO - !

	-- TOUS CAS DE SORTIE PURGES ...
  	-- regularisation_moteur_de_calcul = fonction en tronc commun avec est_pertinente
	PERFORM regularisation_moteur_de_calcul( location_id, 'calcul' );
  	
  	montant_regul = ( select credit_bailleur_sur_provision from regularisation where fk_location = location_id ORDER BY id DESC LIMIT 1 ); 
	
  	raise notice 'A REGLER : %', montant_regul;
	  
	oResult.msg = '[ OK ] - Nouvelle régularisation créee ';
	oResult.value = montant_regul;
	return oResult;

end
$$ 
LANGUAGE plpgsql VOLATILE SET search_path TO primmo,public SECURITY DEFINER;
 --SELECT regularisation_creer ( 28 ); 


DROP FUNCTION IF EXISTS primmo.regularisation_estimer_encours ( int, int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.regularisation_estimer_encours( id_location int default null, id_bien int default null, date_arret date default current_date )
RETURNS numeric( 10, 2 ) as -- table( id int, type_charge_label text, type_ligne_regul_label text, total money, total_individuel money, date_arret date, note text )
$$
declare 
	l int;
BEGIN 	
	raise notice 'FUNCTION : regularisation_estimer_encours';
	
	raise notice E'\t 1st : TRUNCATING estimation tables ...';
	-- reset tables for simulation mode 
	-- UNUSEFULL DUE TO NEXTLINE ( cascade ) >> execute format( 'truncate %I restart identity', table_ligne_regul );
	truncate regularisation_estimation restart identity cascade;

	-- TODO : pour les biens : ajouter un filtre avec les rôles ( propriétaire, gestionnaire )
	if id_location is not null then
		raise notice E'\t RUN for id_location = %', id_location;

		raise notice E'\t 1st : CALLING : F :  regularisation_moteur_de_calcul ...';
		perform regularisation_moteur_de_calcul( id_location, 'calcul', date_appel => date_arret, est_simulation => true );

	elsif id_bien is not null then
		raise notice E'\t RUN for id_bien = %', id_bien;

		for l in ( select id from lister_locataires_presents( id_bien ) ) loop
			raise notice E'\t\t id_location en cours = %', l;
			raise notice E'\t 1st : CALLING : F :  regularisation_moteur_de_calcul ...';

			perform regularisation_moteur_de_calcul( l, 'calcul', date_appel => date_arret, est_simulation => true );
		end loop; 

	else
		raise notice '[ TODO ] : All params null > run for all eligible properties.';
	end if;

	raise notice E'\t 2nd : SUMMING  ...';

	return ( select sum( credit_bailleur_sur_provision ) from regularisation_estimation );
END
$$ language plpgsql volatile SET search_path TO primmo SECURITY DEFINER called on null input;
comment on function regularisation_estimer_encours is 'Point d''entrée pour l''estimation de la situation au vu des charges / provisions. Gère 3 Granularitées : locataire, 1 bien, n biens ( patrimoine éligible = prop = charges_recuperables )';
-- SELECT primmo.regularisation_estimer_encours( id_location => 46 ) as "credit bailleur sur provision";
-- SELECT primmo.regularisation_estimer_encours( id_bien => 2 ) as "credit bailleur sur provision";


/*
 * algo_type : permet d'adapter le retour de la fonction suivant la fonction d'appel
 * 		calcul : pour calculer le montant réel de la régul
 * 		pertinence : pour déterminer l'interet de la regul
 * 
 * 		algo bizarre dans le sens ou les 2 codes partagent un tron commun, mais difficilement factorisable. En tout cas, le modèle mental m'échappe.
 * 
 * 		code à assouplir, pour gérer des simulation. Dans table dédiée ( *_simulation / create ... ( like ... including all )
 */
DROP FUNCTION IF EXISTS regularisation_moteur_de_calcul;
CREATE OR REPLACE FUNCTION regularisation_moteur_de_calcul( IN location_id integer, algo_type TEXT, date_appel date DEFAULT current_date, est_simulation boolean default false )
RETURNS boolean AS
$$
	DECLARE
		id_bien int = ( select location_obtenir_bien( location_id ) );
		c integer; -- charge / used by the foreach LOOP
		r record;
  		row_count int = 0;
  	  	nb_loc int;
  	   	montant_j numeric := 0;
  	    montant_ind_j numeric := 0;
  	    montant_ind_total numeric := 0;
		provisions_payees numeric;
		table_regul text;
		table_ligne_regul text;
		regularisation_existe boolean;
		regularisation_est_cloturable boolean;
	 	id_old_regularisation int;
	 	id_new_regularisation int;
		ligne_regularisation_type int = 1;
		ligne_regularisation_detail jsonb;
	 	date_regul date = now()::timestamp;
	 	date_debut_bail date;
	 	date_fin_bail date;
	 	date_debut_iteration date;
	 	date_fin_iteration date = null;
	 	date_arret_charge date;
	 	date_max date = null;
		date_debut_synthetisation date = null;
	 	d_current date;
	 	periode_charges daterange;
		TEOM_pourcentage int;
	    total_reel numeric := 0;
	    total_global numeric := 0;
	    total_global_ind numeric:= 0;
		ligne_details jsonb = null;
	    type_charges integer[] = ARRAY[ 0, 1, 2, 3, 8888, 9999, 7777 ]; -- appeler la table de config // ARRAY[ 1, 2, 3, 9999 ];
		info_synthetisation text;
		record_debug record;
	BEGIN
	raise notice 'FONCTION : regularisation_moteur_de_calcul';

	if est_simulation then
		raise notice E'\t SIMULATION / ESTIMATION';
		table_regul = 'regularisation_estimation';
		table_ligne_regul = 'ligne_regularisation_estimation';
	else
		raise notice E'\t CALCUL REEL';
		table_regul = 'regularisation';
		table_ligne_regul = 'ligne_regularisation';
	end if;

	regularisation_est_cloturable = regularisation_est_cloturable( location_id );
	regularisation_existe := regularisation_est_presente( location_id );
	TEOM_pourcentage = ( select config ->> 'TEOM_pourcentage' from bien where id = id_bien );

	select lower ( periode_occupation ), upper ( periode_occupation ) INTO date_debut_bail, date_fin_bail from location where id = location_id;

	IF algo_type = 'calcul' THEN 
		raise notice E'\t Type Algo = CALCUL';

		provisions_payees = calcul_provisions_payees( location_id, date_appel );

		-- pre insert
		raise log E'\t table regularisation : pre inserting ...';
		execute format( 'insert into %I ( fk_location, ts_date_regularisation, total_charges_provisionnees ) values
		( $1, $2, $3 ) returning id', table_regul ) 
		into id_new_regularisation
		using location_id, current_timestamp, provisions_payees;
	
		raise log E'\t table regularisation : pre insert OK, id : %', id_new_regularisation;

		raise notice 'Si Regularisation Cloturable ( basée sur la fonction homonyme ) :';
		
	   	if regularisation_est_cloturable THEN 
			raise notice E'\t regul cloturable.';
	    	date_fin_iteration = date_fin_bail;
		else
			raise notice E'\t regul non cloturable.';
			raise notice E'\t date fin iteration à affecter par type de charge ( fin de période de facture ) ... date_fin_iteration : %', date_fin_iteration;
		end if;			 

		raise notice E'\t\t  date_fin_iteration : %', date_fin_iteration; 
	END IF;
	 
	<<types_charges>>
	FOREACH c IN ARRAY type_charges
	LOOP
		raise notice '[ LOOP TYPE CHARGE  ] - type : %', c;

		periode_charges = ( select daterange( min( lower( periode ) ), max( upper( periode ) ) ) 
							from charges 
							where fk_type_charge = c and fk_bien = id_bien );

		IF algo_type = 'calcul' AND NOT regularisation_est_cloturable THEN 
				date_fin_iteration = upper( periode_charges ) - 1;
				
				raise debug 'date fin iteration : %, date_debut_bail : %', date_fin_iteration, date_debut_bail;

				if date_debut_bail > date_fin_iteration then
					continue;
				end if;

		END IF;

		IF regularisation_existe THEN 
			id_old_regularisation = ( select max(id) from REGULARISATION where fk_location = location_id );
			raise notice 'Regul Existe : %', id_old_regularisation;
		
			-- si un type de charge est absent
			IF NOT EXISTS ( select fk_type_charge FROM ligne_regularisation WHERE fk_type_charge = c AND fk_regularisation = id_old_regularisation ) THEN
 				raise debug 'Regul Inexistante. Le type charge : % : est absent de la dernière régularisation : %', c, id_old_regularisation;
				raise debug 'Recherche dans les anciennes régularisations ...';
				
				-- on cherche dans les regularisation précédentes

				row_count = 0;
				FOR r IN ( SELECT 
							reg.id as id_regul, 
							lr.id as id_lr, 
							( lr.ts_date_arret + INTERVAL '1 DAY' ) as date_arret, 
							lr.fk_type_charge as type_charge 
						from regularisation AS reg
						INNER JOIN ligne_regularisation AS lr ON reg.id = lr.fk_regularisation 
						WHERE reg.fk_location = location_id and lr.fk_type_charge = c
						ORDER BY reg.id DESC )
				LOOP 
					--RAISE NOTICE 'REGUL ID : %, Type Charge : %, Date arrêt : %, periode_charges : %', r.id_regul, r.type_charge, r.date_arret, periode_charges;
					raise debug 'Type charge : %, trouvé dans une ancienne régularisation : %,  ligne : %', c, r.id_regul, r.id_lr;
				
					row_count = row_count + 1;
				
					IF date_fin_bail IS NULL THEN
						raise debug 'Bail en cours ...';
						IF  r.date_arret::date + 1 <@ periode_charges THEN
							raise debug 'La période du type charge inclus la deernière  date arret du type charge + 1  ...';
							CASE 
								WHEN algo_type = 'pertinence' THEN
										raise debug 'Algo Type : pertinence'; 
										RETURN TRUE;
								WHEN algo_type = 'calcul' THEN
										raise debug 'Algo Type : calcul'; 
										date_debut_iteration = r.date_arret::date + 1;
								else
									null;
							END CASE;
						END IF; 
					ELSE
						raise notice 'Bail terminé ...';

						IF  r.date_arret::date + 1 <@ periode_charges AND r.date_arret::date + 1 < date_fin_bail THEN 
							raise notice 'La dernière date d arret du type charge + 1 jour précède la fin du bail et est incluse dans la période élargie du type charge  ...';						
							CASE 
								WHEN algo_type = 'pertinence' THEN 
										RETURN TRUE;
								WHEN algo_type = 'calcul' THEN 
										date_debut_iteration = r.date_arret::date + 1;
								else
									null;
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
								WHEN algo_type = 'pertinence' THEN
									CONTINUE;
								WHEN algo_type = 'calcul' THEN
									date_debut_iteration = date_debut_bail;	
								else
									null;									
							END CASE;
					ELSE 
						IF  date_debut_bail::date <@ periode_charges THEN 
							CASE 
								WHEN algo_type = 'pertinence' THEN
									RETURN TRUE;
								WHEN algo_type = 'calcul' THEN
									date_debut_iteration = date_debut_bail;										
								else
									null;
							END CASE;
						END IF;
					END IF;					
				END IF;

			ELSE
				raise notice 'Le type charge : % : est présent dans la dernière régularisation : %', c, id_old_regularisation;
			
				date_arret_charge = ( select ts_date_arret FROM ligne_regularisation WHERE fk_type_charge = c AND fk_regularisation = id_old_regularisation );
			
				IF date_arret_charge + 1 <@ periode_charges THEN 
					raise notice 'Une nouvelle facture est disponible, sur la période de charge suivante : %', periode_charges;
					CASE 
						WHEN algo_type = 'pertinence' THEN 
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
						else
									null;
					END CASE;
				ELSE
					raise notice 'Pas de nouvelles facture disponible';
					CONTINUE;
					/*
					CASE 
						WHEN algo_type = 'pertinence' THEN NULL; -- ON doit laisser l'algo avancer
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

				nb_loc = ( select nb_locataires_present( id_bien, d_current ) );	
	
				-- Specifique Remise individuelle Exceptionnelles
				if c = 0 then
					-- TODO
					-- on va reintegrer le montant de la remise ds les charges, en faveur du locataire
						SELECT 
							sum(montant) as montant_total,
							jsonb_agg( 
								jsonb_build_object( 'montant', montant,
                                'note', note ) ) as jsons_details
						into total_reel, ligne_regularisation_detail
						FROM charges c
						WHERE
							fk_type_charge = 0
							and fk_location = location_id
							AND daterange( date_debut_iteration, NULL ) @> c.date_emission::date;

					if total_reel is not null then 
						execute format( 'insert into %I as t ( fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel, details ) 
			        		values ( $1, $2, $3, $4, $5, $6 ) returning t::text', table_ligne_regul )
						into record_debug
						using id_new_regularisation, c, ligne_regularisation_type, - ( total_reel ), - ( total_reel ), ligne_regularisation_detail;
	
						-- raise notice '%', total_reel;
						-- raise exception '%', record_debug;
					end if;


					exit periode;
				end if;

				-- Specifique Charges Collectives Exceptionnelles
				if c = 7777 then
	
						raise notice 'Type Charge 7777 ( Facture Collective )';

						-- LIP - sans clause group by un aggrégat qui renvoit nil retourne null ( SQL suppose qu'a minima un groupe global est demandé par l'utilisateur ) 
								-- la clause group by change ce comportement et ne ( car le groupe est crée avant même le resultat ... ) 
						execute format( '
							WITH charges_col AS (
					    		SELECT  
									sum( montant ) as total, 
									sum( montant / primmo.nb_locataires_present( %L, c.date_emission::date ) ) as total_ind,
									jsonb_agg( jsonb_build_object( 
										''montant individuel'', c.montant / primmo.nb_locataires_present( %L, c.date_emission::date ),
										''info'', c.note
									)
								) as infos
								FROM charges c
								WHERE
									fk_bien = %L
								and fk_type_charge = 7777
								AND daterange( %L, NULL ) @> c.date_emission::date 
								GROUP BY fk_type_charge 
							) merge into %I as lr
								using charges_col as cc
								on lr.ts_date_arret = ''infinity''
								when not matched then
									insert ( fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel, details ) 
						        	values  ( $1, $2, $3, cc.total, cc.total_ind, cc.infos )', id_bien, id_bien, id_bien, date_debut_iteration, table_ligne_regul )
								using id_new_regularisation, c, ligne_regularisation_type;
						-- PG 15+
						-- returning lr.montant_total, lr.montant_individuel into total_reel, montant_ind_total; 

						raise notice E'\t total reel : %. Total Ind : %', total_reel, montant_ind_total;

/*
					if total_reel is not null and montant_ind_total is not null then 
					end if;
*/
					exit periode;
				end if; 

				-- Specifique Charges Individuelles Exceptionnelles. Absence de periode. 
				if c = 9999 then

					-- CTE pour aggréger les cas de factures individuelles multiples ... ( la clef boucle étant le type_charge, le calcul se fait par aggrégation SUM(); il faut reexpanser l'aggrégat pour obtenir le detail.
					-- Une idée de refacto serait de reflechir à une modification de la clef de boucle. Sachant que certaine charges doivent etre unique ( eau / edf / gaz ... et que d'autres peuvent etre multiples ).
					-- par soucis de factorisation, le meme algo gere ces 2 aspects ( un marqueur permettrait de les différencier et de leur apporter un traitement différent. Utile ? Pas sûr. ) 
						SELECT 
							sum(montant) as montant_total,
							jsonb_agg( 
								jsonb_build_object( 'montant', montant,
                                'note', note ) ) as jsons_details
						into total_reel, ligne_regularisation_detail
						FROM charges c
						WHERE
							fk_type_charge = 9999
							and fk_location = location_id
							AND daterange( date_debut_iteration, NULL ) @> c.date_emission::date;
							-- suppression de la borne superieure de recherhce. Certaines charges individuelles apparaissent entre la fin du bail et la restitution de la caution

					if total_reel is not null then 
						execute format( 'insert into %I ( fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel, details ) 
			        	values ( $1, $2, $3, $4, $5, $6 )', table_ligne_regul )
						using id_new_regularisation, c, ligne_regularisation_type, total_reel, total_reel, ligne_regularisation_detail;
					end if;

					exit periode;
				end if; 

	
				---------------------------------------------------------------------
				-- AUTRES TYPES DE CHARGES --
				---------------------------------------------------------------------

				-- pas de facture sur la période, on base le calcul sur un montant arbitraire / forfaitaire / moyenné
				-- TODO : uniquement si le bail est terminé et que lea regul n'est pas cloturable ( toutes les charges ne sont pas encore facturées )

			    montant_j = ( SELECT montant_journalier
					FROM charges
					WHERE
						fk_type_charge = c
						and fk_bien = id_bien
					AND d_current::date <@ periode::daterange );

				if c = 8888 then -- TEOM : specific TEOM. Gestion des Fractions ( cas phalanstères et autres typologies complexes )
					montant_j = ( montant_j * TEOM_pourcentage ) / 100;
					raise notice 'CAS 8888 : montant_j normal : %, TEOM_pourcentage : %. ', montant_j, TEOM_pourcentage;
					
					if regularisation_est_cloturable then
						date_fin_iteration = date_fin_bail;
					else
						date_fin_iteration = current_date;
					end if;	
				end if; 

--------------------------------------------
				--------------------------------------------
				-- uniquemennt pour les cas de cloture et de synthetisation
				if regularisation_est_cloturable and montant_j is null then 
					raise notice E'\t CALCUL ZONE AVEUGLE';

					if date_debut_synthetisation  is null then
						date_debut_synthetisation = d_current;
					end if;
				
					-- synthetisation forfaitaire
					montant_j = ( select montant_forfaitaire_journalier_individuel from type_charge where id = c );

					if montant_j is not null then -- valeur forfaitaire renseignée
						raise notice E'\t \t type charge : %. montant forfaitaire : %.', c, montant_j ;

						ligne_regularisation_type = 2;
						info_synthetisation = 'Valeur Forfaitaire';

						total_reel = total_reel + montant_j;
					    montant_ind_total = montant_ind_total + montant_j;


					else -- synthetisation ( n-1 )	
						raise notice E'\t \t type charge : %. recherche en : n-1', c;

						ligne_regularisation_type = 3;
						info_synthetisation = 'Valeur ( n-1 )';

						montant_j= ( select ( montant_journalier / nb_locataires_present( id_bien, ( d_current - interval '1 year' )::date ) ) 
									from charges 
									where fk_type_charge = c and fk_bien = id_bien and periode::daterange @> ( d_current - interval '1 year' )::date 
						);

						if montant_j is null then
							raise notice E'\t \t type charge : %. montant synthetique n-1 non disponible. Recherche d''une valeur arbitraire par défault', c;
				
							ligne_regularisation_type = 4;
							info_synthetisation = 'Valeur Arbitraire (  ( n-1 ) non dispo ).';

							montant_j = ( select config -> 'charges_recuperables' -> 'charges' -> c -> 'montant_j_ind_back_up'
											from bien b
											where id = id_bien
							);

							montant_ind_j = montant_j / nb_loc; -- on divise le montant de la charge ( n-1 ) par le nb de locataires ( n-1 )
						else
							raise notice E'\t \t type charge : %. montant synthetique n-1 disponible', c;
						end if;

						total_reel = total_reel + montant_j;
						montant_ind_total = montant_ind_total + montant_j;

					end if;

					-- pour une visibilité sur les cas hybride ( regul naturelle et synthétique )
					ligne_details = jsonb_build_object( 
						'date_debut_synthetisation', date_debut_synthetisation,
						'montant_forfaite_individuel_jour', montant_j,
						'info_synthetisation', info_synthetisation
					);

				else
				  raise notice E'\t CALCUL ZONE NATURELLE ( basée sur factures )';

				  ligne_regularisation_type = 1;

				  total_reel = total_reel + montant_j;
		          montant_ind_j = montant_j / nb_loc; -- on divise le montant de la charge par le nb de locataires du jour
		          montant_ind_total = montant_ind_total + montant_ind_j;
				end if;
				--------------------------------------------
--------------------------------------------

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
		       		       		
			        execute format( 'insert into %I ( fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel, ts_date_arret, details ) 
			        values ( $1, $2, $3, $4, $5, $6, $7)', table_ligne_regul )
					using id_new_regularisation, c, ligne_regularisation_type, total_reel, montant_ind_total, date_max, ligne_details;
	
				end if;

  				raise notice 'type charge : %, d_current : %, Debut Iteration : %, Fin Iteration : %', c, d_current, date_debut_iteration, date_fin_iteration; 
				EXIT periode when d_current = date_fin_iteration;

		        d_current = d_current + 1;
				raise notice '/////////////////////////////////////////////////////////////';
				raise notice '                   LOOP : Temporel                        ';
				raise notice '/////////////////////////////////////////////////////////////';
      		END LOOP; -- sur période

      		raise notice 'Type charge : %, Date debut bail : %, Date fin bail : %, Debut Iteration : %, Fin Iteration : %, date courante dans la boucle : %',
								 c, date_debut_bail, date_fin_bail, date_debut_iteration, date_fin_iteration, d_current;   

			
      		total_reel = 0;
			montant_j = 0;
			montant_ind_j = 0;
		    montant_ind_total = 0;
		    date_max = null;
			ligne_details = null;
			date_debut_synthetisation = null;
   
			raise notice '/////////////////////////////////////////////////////////////';
			raise notice '                   LOOP ITER : Type Charge                        ';
			raise notice '/////////////////////////////////////////////////////////////';
	       	
 		END IF; 
	END LOOP; 

	IF algo_type = 'pertinence' THEN
 		-- aucune pertinence trouvée dans la boucle précédente, dédiées aux charges
 		RETURN false;
 	END IF; 

	IF algo_type = 'calcul' THEN
		-- TODO : recherche des charges INDIVIDUELLES
	end if;	

  	execute format( 'select sum( montant_total), sum( montant_individuel ) from %I where fk_regularisation = $1', table_ligne_regul )
	into total_global, total_global_ind
	using id_new_regularisation;
  
	--montant_regul = total_global - total_global_ind;
	execute format( 'update %I set 
	 	total_charges_reelles_individuelles = $1,
		total_charges_reelles_globalles = $2,
		est_finale = $3
  	where id = $4', table_regul )
	using total_global_ind, total_global, regularisation_est_cloturable, id_new_regularisation;

 	raise notice 'TOTAL GLOBAL: %', total_global; 
	raise notice 'TOTAL GLOBAL INDIVIDUALISE : %', total_global_ind; 
	raise notice 'PROVISION REGLEE : %', provisions_payees;
  	
    RETURN TRUE;
	END
$$
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STRICT;
--SELECT regularisation_moteur_de_calcul( 24, 'calcul' );


-- LIP / Validation de schéma JSON ( une extension dédiée existe )
DROP FUNCTION IF EXISTS regularisation_date_optimale_cloture( int );
CREATE OR REPLACE FUNCTION regularisation_date_optimale_cloture ( id_location int )
RETURNS date as 
$$
 declare
	bien_id int;
	charge int;
	fact_range daterange;
	bail_periode daterange;
	date_fin_bail date;
	d date;
	date_prochaine_disponibilite date;
	d_emission date;
	dates_disponibilites date[];
	date_theorique_cloture_naturelle date; -- date ultime d'emission / saisie d'une facture de charge récupérable 
	delai_saisi_facture int;
	caution_delai_rbst_legal text; 
	marge_rbst interval = '1 month'; 
	fk_periodicite_facture int;
	periodicite_facture int;
	delta_bail_prochaine_facture_max int = 0;
	regularisation_mode_cloture text; -- 'sur_provision' ( optimiser / accelerer le traitement ) // 'sur_facture' ( 3 ans de délai à réception de toutes les factures, avec obligation de justifier au locataire l'appel de regul ) )
	t int; -- tmp data 
BEGIN
	raise notice 'FONCTION : regularisation_date_optimale_cloture';

	date_fin_bail = date_fin_bail( id_location );
	if date_fin_bail is null then
		raise exception '[ KO ] - Bail en cours. Cloture de Regularisation  & recherche de date idéale impossible.';
	end if;

	bien_id = location_obtenir_bien( id_location );

	if not charges_verifier_factures_sont_saisies( bien_id ) then
		raise exception '[ KO ] - Saisie factures en retard.';
	end if;
	-- FIN DES CAS DE SORTIE INITIAUX


	select
		config -> 'charges_recuperables' ->> 'delais_saisie_factures',
		config -> 'charges_recuperables' ->> 'regularisation_mode_cloture'
	into 
		delai_saisi_facture,
		regularisation_mode_cloture
	from bien b
	where id = bien_id;

	bail_periode = ( select periode_occupation from location where id = id_location );

/*
		On considère qu'une date idéale n'a d'interet que sur des regul de cloture ... 
		La presence ou l'absence d'une regul est donc un critère de choix sans importance.
		On pourrait chercher une date optimale avec un bail en cours. SAns etre impossible, ce travail sur les dates aurait lieu dans le cadre d'un context perpetuellement glissant.
		De plus, on considère pertinente une régul des lors qu'au moins une nouvelle facture est dispo ... 
*/
	<<type_charges>>
	for charge in ( select jsonb_object_keys( ( config  -> 'charges_recuperables' -> 'charges' ) ) from bien where id = bien_id )
	loop
		select 
			daterange( min( lower( periode ) ), max( upper( periode ) ) ),
			max( date_emission )
		into fact_range, d_emission
		from charges 
		where fk_bien = bien_id and fk_type_charge = charge;

		fk_periodicite_facture = ( select config -> 'charges_recuperables' #>> string_to_array( 'charges,' || charge || ',config,periodicite', ',' ) from bien where id = bien_id  );
		periodicite_facture = ( select delai_j from periodicite where id_periodicite = fk_periodicite_facture::int );

		raise notice 'BAIL : %. FACT RANGE : %. TYPE CHARGE : %.', bail_periode, fact_range, charge;

		if fact_range @> bail_periode then -- 
			raise notice E'\t BAIL inclus dans la periode de facture pour les charges : %.', charge;
			raise notice E'\t CAS A LA MARGE. RAF pour ce type de charge. Attente facture inutile. Cloture naturelle OK ( pas de synthetisation ). : %.', charge;
			dates_disponibilites = dates_disponibilites || ( upper( fact_range ) + delai_saisi_facture ); 
		else
			raise notice 'CAS NORMAL / recherche de date + choix de synthetisation..';
			raise notice E'\t BAIL non-inclus dans la periode de facture pour les charges ( report ) : %.', charge;
			date_prochaine_disponibilite = ( select d_emission + periodicite_facture + delai_saisi_facture );
			
			raise notice 'date_prochaine_disponibilite : %.', date_prochaine_disponibilite;
			dates_disponibilites = dates_disponibilites || date_prochaine_disponibilite;
		end if;
	end loop;
	
	caution_delai_rbst_legal = ( select config ->> 'caution_delai_rbst' as del from type_bail where id = ( select fk_type_bail from location where id = id_location ) );
	date_theorique_cloture_naturelle = ( select max( del ) from unnest( dates_disponibilites ) AS del ); 

	raise notice 'caution_delai_rbst_legal : %.', caution_delai_rbst_legal ;
	raise notice 'date_theorique_cloture_naturelle : %.', date_theorique_cloture_naturelle;
	raise notice 'dates_disponibilites : %.', dates_disponibilites;	
	raise notice 'regularisation_mode_cloture  : %.', regularisation_mode_cloture ;

	case 
		when regularisation_mode_cloture = 'sur_provision' then 
			raise notice 'REGUL MODE = SUR PROVISION';

			if date_theorique_cloture_naturelle < ( date_fin_bail + caution_delai_rbst_legal::interval + marge_rbst ) then
				raise notice 'REGUL NATURELLE ( possible, mais scenario rare )';	
				return date_theorique_cloture_naturelle;
			end if;

			raise notice 'REGUL A SYNTHETISER';
			raise notice E'\t Recherche de la date la plus proche de la limite ( dfb + delai_legal + marge acceptable )';
				-- on cherche la date d'emission de la derniere facture qui rentre dans le range ( delai_rbst_legal + marge_rbst )
				-- on commence par trier le tableau qui contient les dates en fonction des types de charge
				dates_disponibilites = ( select array( select tab from unnest( dates_disponibilites ) as t(tab) order by tab asc ) );
				raise notice E'\t dates_disponibilites SORT ASC: %.', dates_disponibilites;	


				-- L'idée derrière cette partie est une logique au plus tot. Existe t-il une date idéale antérieure à ( fin bail + delai legal rbst + marge )
				t = 1;
				<<date_dispo>>
				foreach d in ARRAY dates_disponibilites
				loop 
					raise notice E'\t\t in loop. type_charge: %. d : %. Date butoir : %.', t, d, date_fin_bail + caution_delai_rbst_legal::interval + marge_rbst;	
					raise notice E'\t\t .elem : %. ', dates_disponibilites[ t ];

					if d > ( date_fin_bail + caution_delai_rbst_legal::interval + marge_rbst ) then
						raise notice E'\t\t cas de regul naturelle trouvée ( date de dispo de prochaine fact < date butoir de rbst ).'; 	

						-- cas ou la date butoir est dépassée dès la première date	
						if t = 1 then
							raise notice E'\t\t CAS A: La première date dépasse la date limite, on ne peut donc pas renvoyer la précédente. Sortie et résultat post boucle.'; 
							exit date_dispo;
						-- cas ou la date butoir est dépassée pour une des dates du tableau. La première à minima etant valide.
						else
							raise notice E'\t\t CAS B : La n ième date dépasse la date limite, on peut donc renvoyer la précédente.';
							return dates_disponibilites[ t - 1 ]; -- TODO : test toutes les charges à synthetiser
						end if;
 
					end if;
					
					t = t + 1;
				end loop;

				-- logique au plus tot impossible. 
				raise notice E'\t\t CAS C : [ La 1ère date dépasse la date limite ] OU [ aucune date ne la dépasse ]. On renvoie une date basée sur la fin du bail + delai légal de rbst + marge arbitraire.+';
				return date_fin_bail + caution_delai_rbst_legal::interval + marge_rbst;
		else
			raise notice 'REGUL MODE = SUR FACTURE ( = HORS PROVISION, on cherche la date, ou, avec les conditions actuelles, toutes les factures seront théoriquement dispo.';
			return date_theorique_cloture_naturelle;
	end case;
 	
 END;
$$ LANGUAGE plpgsql SET search_path TO primmo,public SECURITY DEFINER STRICT;
COMMENT ON FUNCTION primmo.regularisation_date_optimale_cloture( int ) IS 'pre conditions : bail  terminé ( ou date fin bail présente ) & ( charges à jour & adjacentes ). 
-- on cherche à profiter de la caution versee pour gérer la dernière regularisartion de charges.
		--> +++ : simmlifification 
			-- permet de solder la caution
			-- restituer au locataire 
			-- intégreer la regul des charges au plus tot
			-- alègement mental, limite le suivi, les relances etc
		--> --- 
			-- limite de conformité 1 ( le rbst de la caution & la regul des charges sont 2 opérations différentes )
			-- limite de conformité 2 ( le délai pour que la regul soit effective, peut dépasser le délai légal ).
			-- une petite marge est acceptable, dans le sens ou un locataire ne se plaindra pas.
			-- Mais, cela peut mettre le locataire en difficulté ( en attente de sa caution ) 
			-- impose une solution de ''synthétisation des charges
	 
	  En prenant la config du bien, on connaît :
	  		les type Charge récupérables à considérer
	  		les périodicités des types de charges récupérables

	  IDEE :
	  		pour toute charge recupérable : si date fin bail n''est pas incluse dans la dernière période facturée
	  		alors :
	  			on cherche la prochaine échéance ( max( upper( periode ) ) ) 
	  			on confirme que la dfb est bien incluse dans la période ( ce qui doit etre le cas à 100% )
	  			on stocke la date_prochaine_echeance dans [ date_optimmisee ]
	  
	  		en sortie de boucle, [ date_disponibilite ] contient ttes les échéances qand à la disponibilité des factures à venir
	  		en extraire date_disponibilite_madate_theorique_cloture_naturelleue_cloture_naturelle entre la dfb et la date_disponibilite_max
	  
	  		-> On raporte ça au délai légal
	  			- CLEF DU SPECTACLE -
	 	 			avec la date optimée :
	 					on saura exactement :	
	 						chiffrer naturellement les charges facturables au réel ( facture disponible et incluant la dfb ).
	 						synthétiser les charges dont le délai de disponibilité des factures est trop long ( hos délai légal )
	 					lors de la cloture des charges, elle donne le choix de :
	 						pour temporiser la regul de cloture à la date optimisée ( minimise la synthétisation / maximise la naturalisation )
	 						choix UI ? Algo decisionnel ?
	 						de valider la clôture à la date demandée ( le miw naturel / synthetique dépends des conditions )
	 				
	  
	  		-> Confusion entre le rbst de la caution et la gestion des charges récupérables / provisions ( clause dans le bail ) 
			on s''ajoute une marge ( paramétrée dans le code à 30j )
	  
';
-- SELECT regularisation_date_optimale_cloture( 46 );


DROP FUNCTION IF EXISTS regularisation_creer_depuis_cron( int, text, bigint );
CREATE or replace FUNCTION regularisation_creer_depuis_cron( id_location int, cron_job_name text, cron_job_id bigint )
RETURNS boolean AS
$$
declare
	id_bien int = ( select location_obtenir_bien( id_location ) );
	cron_tpl text;
	cron_cmd text;
begin
 raise notice 'FONCTION : regularisation_creer_depuis_cron';
 raise notice E'\t ARGS - id_location : %, cron_job_name : %, cron_job_id : %.', id_location, cron_job_name, cron_job_id;

 if charges_verifier_factures_sont_saisies( id_bien ) then -- la regularisation est faisable
	 perform regularisation_creer( id_location );

	cron_cmd = ( select format( 'SELECT cron.unschedule( %L )', cron_job_name ) );
	perform dblink_to_pg_cron( cron_cmd );

	return true;
 else -- la regularisation est reportable
	cron_tpl = ( SELECT date_to_cron( ( current_date + interval '7 day'  )::date ) );
	-- cron_sub_cmd = 'select ' || current_schema || '.regularisation_creer_depuis_cron( ' || location_id || ', '' ' || cron_job_name || ''' )';
	cron_cmd = ( select format( 'SELECT cron.alter_job( %L, %L )', cron_job_id, cron_tpl ) );

	perform dblink_to_pg_cron( cron_cmd );

	return false;

	-- email / notify ... rappel saisie facture ( avec le TYPE concerné )
 end if;

end;
$$ LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER STRICT;
comment on function  regularisation_creer_depuis_cron( int, text, bigint  ) is 'Fonction Appelée depuis pg_cron lorsqu''une date idéale provoque le report de la régularisation';
-- select primmo.regularisation_creer_depuis_cron( '26', 'regularisation_en_attente_pour_location_id_26', '13' );

