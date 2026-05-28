-- Récuperer les locataires deja existant d'une base primmo & dupliquer les données vers la db primmo_hub
-- to be run from primmo tenant account 
do $$
declare
	dblink_cx_string text = 'dbname=primmo_hub user=yannick password=Freedom4What';
	r_personas personas%ROWTYPE;
	current_primmo_account_id text = ( select split_part( current_database(), '_', 2 ) );
	nb_lignes int = 0;
	app_menage_access boolean = false;
	id_loc int;
	id_utilisateur text;
	pwd text;
	sql text;
	dblink_msg text;
begin
	perform dblink_connect( '__dblink__', dblink_cx_string );

	raise notice 'current_primmo_account_id: %', current_primmo_account_id;
	for r_personas in ( 
		select * from personas where denomination <> 'Sté'
		union
		select * from personas p where ( p.denomination = 'Sté' and id in ( select fk_personas from location )))
	loop

		raise notice E'\n ----------------- \n START \n -----------------  ';
		
		id_loc = ( select personas_obtenir_locations( r_personas.id  ) limit 1 );

		pwd	= ( select config -> 'menage' ->> 'mdp_menage' 
				from bien 
				where id = ( location_obtenir_bien( id_loc ) ) 
				and config @? '$.menage' ); 
			

		-- CTE required as :
			-- insert on conflict handles only one constraint ( 2 exists in the present case and creating a specific multi column unique constraint seem heavy )
			-- merge may be an option as it offers more flexibility and control in how it handles math cases and relatred actions BUT no returning options in PG15 !
			-- So the CTE is the smartest option ...  	
		sql = 'with main_insert as ( insert into utilisateur ( fk_compte, role_compte, nom, prenom, password, email, telephone ) values (' 
				|| quote_literal( coalesce( current_primmo_account_id, '' )) || ', ' 
				|| quote_literal( r_personas.role) || ', '
				|| quote_literal( coalesce( r_personas.nom, '' )) || ', '
				|| quote_literal( coalesce( r_personas.prenom, '' )) || ', '
				|| coalesce( quote_literal( pwd ), quote_nullable( null ) ) || ', '
				|| coalesce( quote_literal(  r_personas.email ), quote_nullable( null ) ) || ', '
				|| coalesce( quote_literal( r_personas.telephone ), quote_nullable( null ) ) || 
				') on conflict ( id ) do nothing returning id ) 
					select id from main_insert
						union all
					SELECT id
					FROM utilisateur
					WHERE email = ''boem@live.fr''
					limit 1';
			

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
		sql = format ( 'insert into authz ( fk_app_name, fk_utilisateur, access ) values ( %L, %L, %L )',
				1,  id_utilisateur, app_menage_access );
		
		dblink_msg = ( select dblink_exec( '__dblink__', sql ));
		raise notice 'sql : %', sql;

		raise notice 'app_menage_access: %', app_menage_access;
		raise notice 'dblink_msg : %', dblink_msg;
		raise notice 'role : %', r_personas.role;
		raise notice 'nom: %', r_personas.nom;
		raise notice 'prenom: %', r_personas.prenom;
	
		nb_lignes = nb_lignes + 1;
	end loop;

	raise notice 'nb_lignes_personas : %', nb_lignes;

	perform dblink_disconnect( '__dblink__' );
end $$;


-- Supprimer les ROLES crées // Voir version spécifique PSQL avec \gexec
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