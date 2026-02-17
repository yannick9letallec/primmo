-- Pour recuperer les locataires deja existant d'une base primmo, dupliquer les données vers la db primmo_hub

do $$
declare
	pg_cron_cx_string text = 'dbname=primmo_hub user=yannick password=Freedom4What';
	r_personas personas%ROWTYPE;
	current_primmo_account_id text = ( select split_part( current_database(), '_', 2 ) );
	nb_lignes int = ( select count( id ) from personas where denomination <> 'Sté' );
	app_menage_access boolean = false;
	id_loc int;
	id_utilisateur text;
	pwd text;
	sql text;
	dblink_msg text;
begin
	perform dblink_connect( '__dblink__', pg_cron_cx_string );

	raise notice 'current_primmo_account_id: %', current_primmo_account_id;
	for r_personas in ( 
		select * from personas where denomination <> 'Sté'
		union
		select * from personas p where ( p.denomination = 'Sté' and id in ( select fk_personas from location )))
	loop

		raise notice E'\n ----------------- \n START \n -----------------  ';
		
		id_loc = ( select id_location from personas_obtenir_locations( r_personas.id  ) limit 1 );

		pwd	= ( select config -> 'menage' ->> 'mdp_menage' 
				from bien 
				where id = ( location_obtenir_bien( id_loc ) ) 
				and config @? '$.menage.gestion_menage' ); 
			
		sql = 'insert into utilisateur ( fk_compte, role_compte, nom, prenom, password, email, telephone ) values 
			(' 
				|| quote_literal( coalesce( current_primmo_account_id, '' )) || ', ' 
				|| quote_literal( r_personas.role) || ', ' 
				|| quote_literal( coalesce( r_personas.nom, '' )) || ', ' 
				|| quote_literal( coalesce( r_personas.prenom, '' )) || ', '
				|| coalesce( quote_literal( pwd ), quote_nullable( null ) ) || ', '  
				|| coalesce( quote_literal(  r_personas.email ), quote_nullable( null ) ) || ', ' 
				|| coalesce( quote_literal( r_personas.telephone ), quote_nullable( null ) ) || 
			') on conflict do nothing returning id';
 
		raise notice 'sql : %', sql;

		-- 1 - INSERT INTO UTILISATEUR 
		SELECT id 
		into id_utilisateur
		FROM dblink( '__dblink__', sql )		  
		AS t(id text);

		raise notice 'id_utilisateur: %', id_utilisateur;
		 
		if pwd is not null then
			app_menage_access = true;
		else 
			app_menage_access = false;
		end if;

		-- 2 - INSERT INTO authz ( to map user rights 
		sql = format ( 'insert into authz ( fk_app_name, fk_utilisateur, access ) values
				( %L, %L, %L )', 1,  id_utilisateur, app_menage_access );
		
		dblink_msg = ( select dblink_exec( '__dblink__', sql ));
		raise notice 'sql : %', sql;

		raise notice 'app_menage_access: %', app_menage_access;
		raise notice 'dblink_msg : %', dblink_msg;
		raise notice 'role : %', r_personas.role;
		raise notice 'nom: %', r_personas.nom;
		raise notice 'prenom: %', r_personas.prenom;
	end loop;

	raise notice 'nb_lignes_personas : %', nb_lignes;

	perform dblink_disconnect( '__dblink__' );
end $$;


-- pour supprimer les ROLES crées // Voir version spécifique PSQL avec \gexec

do $$
declare
	email_user text;
begin
	for email_user in ( select email from utilisateur where password is not null )
	loop
		raise notice 'email: %', email_user;
		execute format( 'DROP ROLE %I', email_user );
	end loop;
end $$;

select dblink_disconnect( '__dblink__' );


/*
do
$$
declare
	pg_cron_cx_string text = 'dbname=primmo_hub user=yannick password=Freedom4What';
	r_location location%ROWTYPE;
	r_personas personas%ROWTYPE;
	current_primmo_account_id text = ( select split_part( current_database(), '_', 2 ) );
	role_compte app_role; 
	login text;
	pwd text;
	sql text;
begin
	perform dblink_connect( '__dblink__', pg_cron_cx_string );



	raise notice 'current_primmo_account_id: %', current_primmo_account_id;
	for r_location in ( select * from location )
	loop
		role_compte = ( select role from personas where id = r_location.fk_personas );  
		-- dblink( '__dblink__', 'select id from role_compte where label = ''locataire'' ' ) as t( id int ) );

		select * into r_personas from personas where id = (
			select fk_personas from location where id = r_location.id limit 1
		);

		pwd = ( select config -> 'menage' -> 'mdp_menage' from bien where 
					id = ( location_obtenir_bien( r_location.id ) ) 
					and config @? '$.menage.gestion_menage' ); 
			
		pwd = ( select coalesce( pwd,  '[ todo ] > randomize_strong_pwd' ) );

		login = r_personas.email;

		if r_personas.email is null then
			raise notice 'EMAIL IS NULL';
			login = ( select concat_ws( '_', r_personas.prenom, r_personas.nom ) );
		end if;

		sql = 'insert into utilisateur ( fk_compte, role_compte, nom, prenom, password, email, telephone ) values 
			(' 
				|| quote_literal( coalesce( current_primmo_account_id, '' )) || ', ' 
				|| quote_literal( role_compte ) || ', ' 
				|| quote_literal( coalesce( r_personas.nom, '' )) || ', ' 
				|| quote_literal( coalesce( r_personas.prenom, '' )) || ', '
				|| quote_literal( pwd ) || ', '  
				|| coalesce( quote_literal(  r_personas.email ), 'null' ) || ', ' 
				|| coalesce( quote_literal( r_personas.telephone ), 'null' ) || 
			') on conflict ( email ) do nothing';
 
		raise notice 'sql : %', sql;
		 
		perform dblink_exec( '__dblink__', sql );

		raise notice 'id_location : %', r_location.id;
		raise notice 'role_compte : %', role_compte;
		raise notice 'login : %', login;
		raise notice 'nom: %', r_personas.nom;
		raise notice 'prenom: %', r_personas.prenom;
	end loop;

	perform dblink_disconnect( '__dblink__' );
end;
$$;
*/