/* FONCTIONS - BIEN & ACTIF */
/*
 * TODO :
 * 	nb jours loués par an / total
 *	actif_tx_occupztion1
 *
 * LISTE :
 * 		bien_lister_avec_charges_collectives_regularisables
 * 		colocation_calculer_taux_occupation_annuel
 * 		actif_nb_baux
 * 		actif_periodes_vacance
 * 		actif_ajouter_reservation
 * 		actif_annuler_reservation
 * 		actif_confirmer_reservation
 * 		actif_annuler_confirmation_reservation
 * 		actif_lister_reservation
 * 		actif_declarer_inventaire_complet
 * 		actif_declarer_inventaire_incomplet
 * 		actif_lister_statut_inventaire
 * 		
 */

DROP FUNCTION IF EXISTS primmo_bash_dev.colocation_calculer_taux_occupation_annuel;
-- default to brut ( calcul en année pleine )
-- TODO :
	-- gestion du nb de colocataire au dela de la date du jour
CREATE OR REPLACE FUNCTION primmo_bash_dev.colocation_calculer_taux_occupation_annuel( id_bien int, net boolean = false)
RETURNS table( annee text, tx_occupation NUMERIC ) AS
$$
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
	annee_min = ( select extract( year from ( min( lower( periode_occupation )))) from primmo_bash_dev.location );
	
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

			nb_colocataire_reel_sur_annee = ( nb_colocataire_reel_sur_annee + primmo_bash_dev.nb_locataires_present( jours_en_cours ));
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
$$
LANGUAGE plpgsql SET search_path TO 'primmo_bash_dev' SECURITY DEFINER STRICT;
-- SELECT * FROM primmo_bash_dev.colocation_calculer_taux_occupation_annuel( 1 );


DROP FUNCTION IF EXISTS primmo_bash_dev.bien_lister_avec_charges_collectives_regularisables();
CREATE OR REPLACE FUNCTION primmo_bash_dev.bien_lister_avec_charges_collectives_regularisables ()
RETURNS table( id int, bien_label text ) AS
$$
   		select 
			id,
			label
		from bien
		where config ? 'charges_recuperables'
		order by id ASC
$$
LANGUAGE SQL SET search_path TO primmo_bash_dev,public SECURITY DEFINER STRICT;
SELECT * FROM primmo_bash_dev.bien_lister_avec_charges_collectives_regularisables(  );
		
		
DROP FUNCTION IF EXISTS primmo_bash_dev.bien_nb_baux( int );
CREATE OR REPLACE FUNCTION primmo_bash_dev.bien_nb_baux ( id_bien int = 1 )
RETURNS table( id_bien int, id_actif int, LABEL TEXT, nb_baux int ) AS
$$
	select 
		distinct id_bien as id_bien,
		a.id as id_actif, 
		a.label,
		count( periode_occupation ) over ( partition by a.id ) as nb_baux
	from primmo_bash_dev.location c
	right outer join primmo_bash_dev.actif a on c.fk_actif = a.id
	where a.fk_bien = id_bien
	order by a.id asc, nb_baux desc;
$$
LANGUAGE SQL SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- SELECT * FROM primmo_bash_dev.bien_nb_baux( 4 );


DROP FUNCTION IF EXISTS primmo_bash_dev.bien_valider_etat_facture ( int );
CREATE OR REPLACE FUNCTION primmo_bash_dev.bien_valider_etat_facture( id_bien int = 1 )
RETURNS table( id_bien int, id_actif int, LABEL TEXT, nb_baux int ) AS
$$
	/*
	 * obtenir les charges_recuperables ( si null noop / sortie )
	 * 1 - verif adjacence
	 * 		si ok / TRUE
	 * 		si KO : exit / error ? / msg
	 * 2 - verif completude
	 *	 	si ok / TRUE
	 * 		si KO : exit / error ? / msg 
	 */
	select 
		distinct id_bien as id_bien,
		a.id as id_actif, 
		a.label,
		count( periode_occupation ) over ( partition by a.id ) as nb_baux
	from primmo_bash_dev.location c
	right outer join primmo_bash_dev.actif a on c.fk_actif = a.id
	where a.fk_bien = id_bien
	order by a.id asc, nb_baux desc;
$$
LANGUAGE SQL SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
/*
DROP FUNCTION IF EXISTS primmo_bash_dev.bien_bilan_occupation;
CREATE OR REPLACE FUNCTION primmo_bash_dev.bien_bilan_occupation( )
RETURNS table( chambre_id int, vacances datemultirange ) AS
$$
 
$$
LANGUAGE sql SET search_path TO 'primmo_bash_dev' SECURITY DEFINER STRICT;
*/


DROP FUNCTION IF EXISTS primmo_bash_dev.actif_periodes_vacance;
CREATE OR REPLACE FUNCTION primmo_bash_dev.actif_periodes_vacance( id_bien int DEFAULT 1 )
RETURNS table( chambre_id int, vacances datemultirange ) AS
$$
 declare
	r record;
	u record;
	return_row record;
	mise_en_service date;
	borne_superieure date;
	periode_activite datemultirange;
 begin
	raise notice 'FONCTION : periodes_vacance';
	
	mise_en_service = ( select t.mise_en_service from primmo_bash_dev.bien t where t.id = 1 );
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
$$
LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- ELECT * FROM primmo_bash_dev.actif_periodes_vacance( );


-- PB : default parameters values are mapped to the corresponding table's one ... bad for maintenance.
-- The keyword DEFAULT exists for INSERT clause but can not be used in any expression ( including coalesce ).
DROP FUNCTION IF EXISTS primmo_bash_dev.actif_ajouter_reservation;
CREATE OR REPLACE FUNCTION primmo_bash_dev.actif_ajouter_reservation
( id_actif int, denomination_reservataire text, montant_arrhes NUMERIC DEFAULT 100.00, ts_date_creation timestamp DEFAULT now(), note text DEFAULT '' )
RETURNS void AS
$$
		insert into reservation ( fk_actif, denomination_reservataire, montant_arrhes, ts_date_creation, note ) values 
		( id_actif, denomination_reservataire, montant_arrhes, ts_date_creation, note );
$$
LANGUAGE sql SET search_path TO 'primmo_bash_dev' SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo_bash_dev.actif_confirmer_reservation;
CREATE OR REPLACE FUNCTION primmo_bash_dev.actif_confirmer_reservation( 
	denom denomination, app_r app_role, nom text, prenom text, mail text, txt text, -- personas part
	id_actif int, id_resa int, type_bail int, date_debut_bail date, loyer_hc numeric, caution NUMERIC, caution_n_fois int, provision_charge_mensuelle NUMERIC -- location part 
) RETURNS boolean AS
$$
DECLARE
	id_personas int;
	id_location int;
BEGIN
/*
	insert into personas ( denomination, app_role, nom, prenom, email, note ) values ( denom, app_r, nom, prenom, mail, txt ) returning id into id_personas;
	insert into location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_mensuel_hc, montant_caution, caution_nb_versement, provision_charge_mensuelle ) values 
		( id_actif, id_resa, type_bail, daterange( date_debut_bail, null ), loyer_hc, caution, caution_n_fois, charges ) returning id into id_location;

	if id_personas is not null and id_location is not null then
		return true;
	else
		return false;
	end if;
*/
	return false;
END 
$$
LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
--SELECT * FROM primmo_bash_dev.actif_confirmer_reservation();


DROP procedure IF EXISTS primmo_bash_dev.actif_annuler_confirmation_reservation( int, int );
CREATE OR REPLACE PROCEDURE primmo_bash_dev.actif_annuler_confirmation_reservation( id_pers int, id_loc int )
AS $$
	delete from personas where id = id_pers;
	delete from location where id = id_loc;
	delete from location_tiers where fk_location = id_loc;
$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER;
--CALL primmo_bash_dev.actif_annuler_confirmation_reservation(100,100);


DROP FUNCTION IF EXISTS primmo_bash_dev.actif_lister_reservation;
CREATE OR REPLACE FUNCTION primmo_bash_dev.actif_lister_reservation()
RETURNS TABLE( bien text, actif text, denomination_reservataire text, date_creation date, date_peremption date, montant_arrhes NUMERIC, note text ) AS
$$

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

$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- SELECT * FROM primmo_bash_dev.actif_lister_reservation();


DROP FUNCTION IF EXISTS primmo_bash_dev.actif_declarer_inventaire_complet( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.actif_declarer_inventaire_complet( id_actif int )
RETURNS text AS 
$$
	update actif a
	set est_inventaire_complet = true 
	where 
		id = id_actif
	returning label;
$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo_bash_dev.actif_declarer_inventaire_incomplet( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.actif_declarer_inventaire_incomplet( id_actif int )
RETURNS text AS 
$$
	update actif a
	set est_inventaire_complet = false 
	where 
		id = id_actif
	returning label;
$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo_bash_dev.actif_lister_statut_inventaire( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.actif_lister_statut_inventaire( id_bien int )
RETURNS table( actif text, statut text ) AS 
$$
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
$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- SELECT * FROM primmo_bash_dev.actif_lister_statut_inventaire( 2 );


DROP FUNCTION IF EXISTS primmo_bash_dev.entretient_ajouter( text, text, text, text, date, boolean, text, text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.entretient_ajouter( label text, id_equip text DEFAULT NULL, id_bien text DEFAULT NULL, id_actif text DEFAULT NULL,  date_entretient date DEFAULT now(), est_professionnel boolean DEFAULT false, note text DEFAULT '', r text DEFAULT 'YLT' )
RETURNS void AS 
$$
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
				id = 'fk_actif';
				id_val = id_actif;
		end case;
		
		sql = format( 'insert into %I ( label, realise_par, ts_date_entretient, est_entretient_realise_par_professionnel, note, %I ) 
					    values ( %L, %L, %L, %L, %L, %L ) 
     					returning id_entretient', t, id, label, r, date_entretient, est_professionnel, note, id_val ); 

		raise notice 'SQL: %.', sql;
		execute sql;
	end
$$
LANGUAGE plpgsql SET search_path TO primmo_bash_dev,public SECURITY DEFINER STRICT;
/*
select * FROM primmo_bash_dev.entretient_ajouter( LABEL => 'Entretient de la cuve', id_equip => '01JXX3P6ZFJJFPA36NYPZ8YWCX', est_professionnel => false, note => 'OK format / execute / %L / %I... Nice !' );
select * FROM primmo_bash_dev.entretient_ajouter( label => 'Détartrage SDB. Nettoyage Tapis...', id_bien => '2', est_professionnel => false, note => 'Type Juggling ... May be Nice - So Nice !' );
select * FROM primmo_bash_dev.entretient_ajouter( label => 'Détartrage SDB. Nettoyage Tapis...', id_actif => '22', est_professionnel => false, note => 'Coup de propre et de peinture. Jointage à neuf SDB.' )
*/






