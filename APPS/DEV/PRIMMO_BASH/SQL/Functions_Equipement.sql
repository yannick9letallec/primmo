/* FONCTIONS EQUIPEMENTS */
/*
 * LISTE :
 * 		equipement_lister_par_actif
 * 		**equipement_lister_par_bien
 * 		equipement_lister_par_caategorie
 *		equipement_dissocier
 *		equipement_associer_actif
 *		equipement_lister_entretient
 *		equipement_ajouter_entretient
 *
 */


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_lister_par_actif( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_lister_par_actif ( id_actif int )
RETURNS table( categorie text, label TEXT, marque TEXT, reference text, numero_serie text, prix_achat int, ts_date_achat date, ts_date_mise_en_service date, est_entretient_obligatoire boolean ) AS 
$$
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
	from association_equipement a 
	inner join equipement e on e.id_equipement = a.fk_id_equipement 
	inner join actif actif on a.fk_id_actif = actif.id
	inner join categories_equipement c on c.id_categorie = e.fk_categorie_equipement
	inner join bien b ON actif.fk_bien = b.id
	WHERE actif.id = id_actif
	order by c.id_categorie;
$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER;
-- select * FROM primmo_bash_dev.equipement_lister_par_actif( 12 );

/*
DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_lister_par_bien( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_lister_par_bien ( id_bien int )
RETURNS table( id int, nom TEXT, prenom TEXT, debut_bail text, fin_bail text, label_actif text ) AS 
$$

$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER;
select primmo_bash_dev.equipement_lister_par_bien( 4 );
*/

DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_lister_par_categorie( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_lister_par_categorie ( id_cat int )
RETURNS table( label_categorie text, label_actif text, label TEXT, marque TEXT, reference text, numero_serie text, prix_achat int, ts_date_achat date, ts_date_mise_en_service date, est_entretient_obligatoire boolean  ) AS 
$$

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
	from primmo_bash_dev.equipement e
	inner join association_equipement ass on ass.fk_id_equipement = e.id_equipement 
	inner join actif a on ass.fk_id_actif = a.id
	GROUP BY e.id_equipement HAVING e.fk_categorie_equipement = id_cat;

$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER;
-- select * FROM primmo_bash_dev.equipement_lister_par_categorie( 5 );


/*
DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_lister_libres ( ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_lister_libre ( )
RETURNS table( label_categorie text, label_actif text, label TEXT, marque TEXT, reference text, numero_serie text, prix_achat int, ts_date_achat date, ts_date_mise_en_service date, est_entretient_obligatoire boolean  ) AS 
$$
	SELECT 
		e.id_equipement,
		e.LABEL,
		e.marque,
		e.reference,
		e.numero_serie,
		e.prix_achat,
		e.ts_date_achat,
		e.ts_date_mise_en_service,
		e.est_entretient_obligatoire
	from primmo_bash_dev.equipement e
	left outer join association_equipement ass on ass.fk_id_equipement = e.id_equipement 
	where 
		ass.id_association_equipement is null;
$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER;	
*/


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_dissocier ( text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_dissocier( id_equip text )
RETURNS text AS 
$$
	with cte as (
			select 
				DISTINCT ON ( fk_id_equipement, ts_date_debut ) id_association_equipement id,
				ts_date_debut as association_en_cour 
			from association_equipement 
			where fk_id_equipement = id_equip
			ORDER BY ts_date_debut DESC, fk_id_equipement
			LIMIT 1
	) update association_equipement 
			set ts_date_fin = now() - interval '1 day'
			from cte
			where id_association_equipement = id  
			returning id_association_equipement

$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER;	
-- select primmo_bash_dev.equipement_dissocier( '01JXPXGSPMBXCW299PQ88NN5PJ' );


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_associer_actif ( text, int, text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_associer_actif( id_equip text, id_act int, msg text DEFAULT '' )
RETURNS text AS 
$$
	with cte as (
		select equipement_dissocier( id_equip ) as dissociation
	) insert into association_equipement ( fk_id_equipement, fk_id_actif, ts_date_debut, note )
			values ( id_equip, id_act, now(), replace( ( select dissociation from cte ), ( select dissociation from cte ), msg ) )
			returning id_association_equipement as id_ass_eq
$$
LANGUAGE sql SET search_path TO primmo_bash_dev,public SECURITY DEFINER;	
-- select primmo_bash_dev.equipement_associer_actif( '01JXPXGSPMBXCW299PQ88NN5PJ', 22, 'wxc' );


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_lister_entretient( text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_lister_entretient( id_equip text )
RETURNS table( label_equipemtn text, label_entretient TEXT, date_entretient date, est_entretient_professionnel boolean, note text ) AS 
$$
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
$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER;
-- select * FROM primmo_bash_dev.equipement_lister_entretient( '01JXX3P6ZFJJFPA36NYPZ8YWCX' );


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_ajouter_entretient( text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_ajouter_entretient( id_equip text )
RETURNS table( label_equipemtn text, label_entretient TEXT, date_entretient date, est_entretient_professionnel boolean, note text ) AS 
$$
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
$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER;
