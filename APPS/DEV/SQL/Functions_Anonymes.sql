-- Récuperer les locataires deja existant d'une base primmo & dupliquer les données vers la db primmo_hub
--> !! run from a primmo_tenant account 
do $$
declare
	dblink_cx_string text = 'dbname=primmo_hub user=yannick password=Freedom4What';
	r_personas personas%ROWTYPE;
	current_primmo_account_id text = ( select split_part( current_database(), '_', 2 ) );
	nb_lignes int = 0;
	dblink_msg text;
begin
	perform dblink_connect( '__dblink__', dblink_cx_string );

	raise notice 'current_primmo_account_id: %', current_primmo_account_id;
	for r_personas in ( 
	/* 1st shot - based on dénomination
		select * from personas where denomination <> 'Sté' -- exclu les gestionnaires
		union
		select * from personas p where ( p.denomination = 'Sté' and id in ( select fk_personas from location ))) 	*/
	-- 2st shot - based on app_role
		select * from personas where ROLE IN ( 'locataire', 'proprietaire', 'prestataire' ) -- TODO : gestionnaire / Sté ( email partagés cassent unicité )
	)
	loop
		DECLARE
			app_menage_access boolean = false;
			id_loc int;
			id_utilisateur text;
			personas_role text;
			pwd text;
			sql text;
			app text;
		BEGIN
			raise notice E'\n ----------------- \n START \n -----------------  ';
			
			id_loc = ( select personas_obtenir_locations( r_personas.id  ) limit 1 );
	
			personas_role = r_personas.ROLE;
			
			-- pour les locataires en colocation éligibles à l''application ménage & les propriétaires '( eligibles toutes app )'
			IF personas_role = 'locataire' THEN 
				pwd	= ( select config -> 'menage' ->> 'mdp_menage' 
						from bien 
						where id = ( location_obtenir_bien( id_loc ) ) 
						and config @? '$.menage' ); 
			ELSIF personas_role = 'prestataire' THEN
				pwd = 'presta';
			ELSIF personas_role = 'proprietaire' THEN
				pwd = 'admin';
			END IF;
			
			-- coalesce = return la première valeur null
			-- quote_litteral = gere les echappements de caractères spéciaux
			-- quote_nullable = gère la mise en littéral des valeurs NULL
			-- format() handles that ( %I, %L ... )
			-- 2 parts CTE :
			sql = format ( 'insert into utilisateur ( fk_compte, role_compte, nom, prenom, password, email, telephone ) 
						values ( %L, %L, %L, %L, %L, %L, %L ) 
						on conflict ( id ) do nothing 
						returning id', 
							coalesce( current_primmo_account_id, '' ), 
							r_personas.role,
							coalesce( r_personas.nom, '' ),
							coalesce( r_personas.prenom, '' ),
							COALESCE( pwd, NULL ),
							coalesce( r_personas.email, null ),
							coalesce( r_personas.telephone, null ) );
	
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
	
			-- 2 - INSERT INTO authz ( to map user rights )
			IF personas_role = 'locataire' THEN 
				sql = format ( 'insert into authz ( fk_app_name, fk_utilisateur, access ) values ( %L, %L, %L )',
					1, id_utilisateur, app_menage_access );
				
				dblink_msg = ( select dblink_exec( '__dblink__', sql ));
				raise notice 'sql : %', sql;
				
			ELSIF personas_role = 'proprietaire' THEN
				FOREACH app IN ARRAY ARRAY[ 1,2,3,4 ] -- voir app_name in primmo_hub
				loop 
					sql = format ( 'insert into authz ( fk_app_name, fk_utilisateur, access ) values ( %L, %L, %L )',
						1, id_utilisateur, app_menage_access );
					
					dblink_msg = ( select dblink_exec( '__dblink__', sql ));
					raise notice 'sql : %', sql;
				END loop;
					
			ELSIF personas_role = 'prestataire' THEN
				PERFORM FROM prestation_contrat 
					WHERE fk_personas = r_personas.id 
					and fk_bien in ( 
						select id from bien where config ? 'mode_exploitation_commerciale' and config ->> 'mode_exploitation_commerciale' = 'colocation' 
					);
					
				 sql = format ( 'insert into authz ( fk_app_name, fk_utilisateur, access ) values ( %L, %L, %L )',
					1, id_utilisateur, app_menage_access );
				
				dblink_msg = ( select dblink_exec( '__dblink__', sql ));
				raise notice 'sql : %', sql;
				
			END IF;
			
	
			raise notice 'app_menage_access: %', app_menage_access;
			raise notice 'dblink_msg : %', dblink_msg;
			raise notice 'role : %', r_personas.role;
			raise notice 'nom: %', r_personas.nom;
			raise notice 'prenom: %', r_personas.prenom;
	
			nb_lignes = nb_lignes + 1;
		END;
	end loop;

	raise notice 'nb_lignes_personas : %', nb_lignes;

	perform dblink_disconnect( '__dblink__' );
end $$;


select dblink_disconnect( '__dblink__' );


-- Supprimer les ROLES crées // Voir version spécifique PSQL avec \gexec
-- si les roles sont présents ds la table primmo_hub/utilisateur
do $$
declare
	email_user text;
begin
	for email_user in ( select email from utilisateur where password is not null )
	loop
		raise notice 'email: %', email_user;
		execute format( 'DROP ROLE %I', email_user );
	end loop;
	truncate utilisateur restart identity cascade;
end $$;

-- sinon :
SELECT format('DROP ROLE %I;', rolname) FROM pg_roles WHERE rolname LIKE '%@%' \gexec
truncate utilisateur restart identity cascade;