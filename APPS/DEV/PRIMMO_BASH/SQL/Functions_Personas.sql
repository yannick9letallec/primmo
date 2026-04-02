/* FONCTIONS PERSONAS */

/*
 * LISTE :
 *	personas_obtenir_locations
 * personas_obtenir_location_active( id_personas ) 
 *	personas_obtenir_actifs
 *	personas_obtenir_biens

*/


DROP FUNCTION IF EXISTS primmo_bash_dev.personas_obtenir_locations( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.personas_obtenir_locations ( id_personas int DEFAULT 0 )
RETURNS 
( id_location int ) AS 
$$
	select 	l.id 
	from personas p 
	inner join location l on l.fk_personas = p.id
	where p.id = id_personas
	order by id desc;
		
$$ language sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo_bash_dev.personas_obtenir_location_active( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo_bash_dev.personas_obtenir_location_active ( id_personas int DEFAULT 0 )
RETURNS INT AS 
$$
	select l.id 
	from personas p 
	inner join location l on l.fk_personas = p.id
	where p.id = id_personas
	and  upper( l.periode_occupation ) is null
	order by id desc;
		
$$ language sql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
select primmo_bash_dev.personas_obtenir_location_active( 45 );

/*
		inner join actif a on a.id = l.fk_actif
		inner join bien b on b.id = a.fk_bien
		where 1 = 1
*/