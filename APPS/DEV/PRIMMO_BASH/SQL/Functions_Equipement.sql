/* FONCTIONS EQUIPEMENTS */
/*
 * LISTE :
 * 		equipement_lister_par_actif
 * 		equipement_lister_a_associer
 * 		**equipement_lister_par_bien
 * 		equipement_lister_qte_toutes_categories
 * 		equipement_lister_par_categorie
 *		equipement_dissocier
 *		prepa_equipement_lister_par_actif 
 *		equipement_associer_actif
 *		equipement_lister_entretient
 *		equipement_ajouter_entretient
 *		equipement_rechercher
 * 		equipement_declarer_fin_de_vie
 *
 *		TODO :
 *			equipement_est_sous_garantie
 *			
 */


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_lister_a_associer() RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_lister_a_associer ()
RETURNS table( categorie text, id_equipement text, label TEXT, marque TEXT, reference text, numero_serie text, prix_achat int, ts_date_achat date, ts_date_mise_en_service date, est_entretient_obligatoire boolean ) AS 
$$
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
	left outer join equipement_association_actif a on e.id_equipement = a.fk_equipement 
	inner join categories_equipement c on c.id_categorie = e.fk_categorie_equipement
	WHERE 
		a.id_association_equipement is null
		or (
			a.id_association_equipement is not null
			and
			a.id_association_equipement = ANY (
				select distinct on ( fk_equipement ) id_association_equipement from equipement_association_actif where ts_date_fin is not null order by fk_equipement desc
			)
		)
	order by c.id_categorie, e.label;
$$ LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
/*
select * FROM primmo_bash_dev.equipement_lister_a_associer();
select DISTINCT fk_id_equipement FROM primmo_bash_dev.equipement_association_actif WHERE ts_date_fin is not NULL;
select * FROM primmo_bash_dev.equipement_association_actif WHERE fk_id_equipement = '01JXPXGSPMBXCW299PQ88NN5PJ';
select distinct on ( ts_date_debut ) fk_id_equipement,ts_date_debut, ts_date_fin from primmo_bash_dev.equipement_association_actif where ts_date_fin is not null order by ts_date_debut DESC;
*/


DROP FUNCTION IF EXISTS primmo_bash_dev.prepa_equipement_lister_par_actif () RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.prepa_equipement_lister_par_actif ()
RETURNS table( label text ) AS 
$$
	SELECT
		concat_ws( ' ', b.label, '>', a.label, '(', count(ass.id_association_equipement), ')', ':', a.id )	
	FROM
		primmo_bash_dev.actif a
	left outer JOIN bien b ON a.fk_bien = b.id
	LEFT OUTER JOIN equipement_association_actif ass ON ass.fk_actif = a.id
	WHERE ass.ts_date_fin IS NULL
	GROUP BY b.label, a.id
	ORDER BY b.label, a.label
$$ LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;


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
	from equipement_association_actif a 
	inner join equipement e on e.id_equipement = a.fk_equipement 
	inner join actif actif on a.fk_actif = actif.id
	inner join categories_equipement c on c.id_categorie = e.fk_categorie_equipement
	inner join bien b ON actif.fk_bien = b.id
	WHERE 
		actif.id = id_actif
		and
		a.ts_date_fin is null
	order by c.id_categorie;
$$ LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- select * FROM primmo_bash_dev.equipement_lister_par_actif( 12 );



/*
DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_lister_par_bien( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_lister_par_bien ( id_bien int )
RETURNS table( id int, nom TEXT, prenom TEXT, debut_bail text, fin_bail text, label_actif text ) AS 
$$

$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
select primmo_bash_dev.equipement_lister_par_bien( 4 );
*/
DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_lister_qte_toutes_categories() RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_lister_qte_toutes_categories( )
RETURNS setof text AS 
$$
	SELECT 
		concat_ws( ' ',
				c.label, 
				'(', 
				count(e.id_equipement), 
				')', 
				':', 
				c.id_categorie 
		)
	FROM primmo_bash_dev.categories_equipement c
	LEFT OUTER JOIN primmo_bash_dev.equipement e ON e.fk_categorie_equipement = c.id_categorie 
	GROUP by c.id_categorie
	ORDER BY count( e.id_equipement ) desc; 
$$ LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- select * FROM primmo_bash_dev.equipement_lister_qte_toutes_categories( );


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
	inner join equipement_association_actif ass on ass.fk_equipement = e.id_equipement 
	inner join actif a on ass.fk_actif = a.id
	GROUP BY e.id_equipement HAVING e.fk_categorie_equipement = id_cat;

$$ LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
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
	left outer join equipement_association_actif ass on ass.fk_id_equipement = e.id_equipement 
	where 
		ass.id_association_equipement is null;
$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER	 STRICT;
*/


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_dissocier ( text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_dissocier( id_equip text )
RETURNS text AS 
$$
	with cte as (
			select 
				DISTINCT ON ( fk_equipement, ts_date_debut ) id_association_equipement id,
				ts_date_debut as association_en_cour 
			from equipement_association_actif 
			where fk_equipement = id_equip
			ORDER BY ts_date_debut DESC, fk_equipement
			LIMIT 1
	) update equipement_association_actif 
			set ts_date_fin = now() - interval '1 day'
			from cte
			where id_association_equipement = id  
			returning id_association_equipement

$$
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER	 STRICT;
-- select primmo_bash_dev.equipement_dissocier( '01JXPXGSPMBXCW299PQ88NN5PJ' );


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_associer_actif ( text, int, text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_associer_actif( id_equip text, id_act int, msg text DEFAULT '' )
RETURNS text AS 
$$
	with cte as (
		select equipement_dissocier( id_equip ) as dissociation
	) insert into equipement_association_actif ( fk_equipement, fk_actif, ts_date_debut, note )
			values ( id_equip, id_act, now(), replace( ( select dissociation from cte ), ( select dissociation from cte ), msg ) )
			returning id_association_equipement as id_ass_eq
$$ LANGUAGE sql SET search_path TO primmo_bash_dev,public SECURITY DEFINER	 STRICT;
-- select primmo_bash_dev.equipement_associer_actif( '01JXPXGSPMBXCW299PQ88NN5PJ', 5, 'Blah Blah 123 é' );


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_declarer_fin_de_vie( text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_declarer_fin_de_vie( id_equip text )
RETURNS text AS 
$$
	select equipement_dissocier( id_equip );
	update equipement set est_fin_de_vie = true where id_equipement = id_equip returning id_equipement;
$$ LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- select primmo_bash_dev.equipement_declarer_fin_de_vie( '01JXQJKVVJWE7DN2VMYY72YVDK' );


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_rechercher( text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_rechercher( txt text )
RETURNS TABLE( id_eq text, LABEL text, vendu_par text, marque text, reference text, numero_serie text, note text ) AS 
$$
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
$$ LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- select primmo_bash_dev.equipement_rechercher( 'Hotte' );


-- TODO adapter à la cible ( equipement, bien, actif )
DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_lister_entretient( text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_lister_entretient( id_equip text )
RETURNS table( label_equipement text, label_entretient TEXT, date_entretient date, est_entretient_professionnel boolean, note text ) AS 
$$
	 select 
		eq.label,
		e.label, 
		e.ts_date_entretient::date,
		e.est_entretient_realise_par_professionnel,
		e.note
	from entretient_equipement e 
	inner join equipement eq on eq.id_equipement = e.fk_equipement 
	WHERE e.fk_equipement = id_equip
	order by e.ts_date_entretient desc;
$$ LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- select * FROM primmo_bash_dev.equipement_lister_entretient( '01JXX3P6ZFJJFPA36NYPZ8YWCX' );


DROP FUNCTION IF EXISTS primmo_bash_dev.equipement_ajouter_entretient( text, text, date, boolean, text ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.equipement_ajouter_entretient( LABEL text, id_equip text, date_entretient date DEFAULT now(), est_professionnel boolean DEFAULT false, statut text DEFAULT 'A FAIRE', note text DEFAULT '', r text DEFAULT 'YLT' )
RETURNS text AS 
$$
	 insert into entretient_equipement ( label, realise_par, ts_date_entretient, est_entretient_realise_par_professionnel, note, fk_equipement ) 
	 values ( label, r, date_entretient, est_professionnel, note, id_equip )
     returning id_entretient;
$$ LANGUAGE sql SET search_path TO primmo_bash_dev,public SECURITY DEFINER STRICT;
-- select * FROM primmo_bash_dev.equipement_ajouter_entretient( LABEL => 'Entretient de la cuve', id_equip => '01JXX3P6ZFJJFPA36NYPZ8YWCX', est_professionnel => false, statut => 'FAIT', note => 'une note de plus à mon palmares' )


DROP FUNCTION IF EXISTS primmo_bash_dev.entretient_lister( text );
CREATE OR REPLACE FUNCTION primmo_bash_dev.entretient_lister( ent_statut text DEFAULT 'TOUT' )
RETURNS table( cible_entretient text, statut text, LABEL TEXT, date_creation date, date_entretient date, realise_par text, est_entretient_professionnel boolean, note text ) AS 
$$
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
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- select * FROM primmo_bash_dev.entretient_lister( 'TOUT' )


