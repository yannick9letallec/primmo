/* FONCTIONS PERSONAS */

/*
 * LISTE :
 *	personas_obtenir_locations
 *  personas_obtenir_location_active( id_personas ) 
 *	personas_obtenir_actifs ?
 *	personas_obtenir_biens ?
 *  personas_ajouter

*/
DROP function IF EXISTS personas_ajouter ( ) CASCADE;
CREATE OR REPLACE function personas_ajouter ( denom denomination, role app_role, nom text, prenom text, email text, note text ) returns int 
SET search_path TO primmo,public security DEFINER STRICT
BEGIN ATOMIC  
	insert into personas ( denomination, role, nom, prenom, email, note ) values ( denom, role, nom, prenom, email, note ) returning id;
END;
COMMENT ON FUNCTION personas_ajouter IS 'FUNCTION. Permet d''ajouter une personas.';

DROP FUNCTION IF EXISTS primmo.personas_obtenir_locations( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.personas_obtenir_locations ( id_personas int DEFAULT 0 )
RETURNS int AS 
$$
	select 	l.id 
	from personas p 
	inner join location l on l.fk_personas = p.id
	where p.id = id_personas
	order by id desc;
		
$$ language sql SET search_path TO primmo SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo.personas_obtenir_location_active( int ) RESTRICT;
CREATE OR REPLACE FUNCTION primmo.personas_obtenir_location_active ( id_personas int DEFAULT 0 )
RETURNS INT AS 
$$
	select l.id 
	from personas p 
	inner join location l on l.fk_personas = p.id
	where p.id = id_personas
	and  upper( l.periode_occupation ) is null
	order by id desc;
		
$$ language sql SET search_path TO primmo SECURITY DEFINER STRICT;
select primmo.personas_obtenir_location_active( 45 );

/*
		inner join actif a on a.id = l.fk_actif
		inner join bien b on b.id = a.fk_bien
		where 1 = 1
*/