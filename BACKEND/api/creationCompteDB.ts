import { Client } from "https://deno.land/x/postgres/mod.ts";

export async function finaliserCreationCompteDB( ulid, email ){
	let logical_spacename = 'primmo_' + ulid,
		pg_tablespace_dir = '/var/lib/pgsql/pg_tblspc/',
		template = 'primmo_account_template_db',
		role_name = 'primmo_deno_user_a_virer',
		group = 'primmo_createur_compte_user',
		user_password = '007'

	let tablespace_location = pg_tablespace_dir + logical_spacename.toUpperCase()
	
	const account_handling_client = new Client({
		user: "primmo_account_handling_user",
		database: "primmo_generic_db",
		hostname: "127.0.0.1",
		port: 5432,
		password: "c9C6M9R98EKXFsd!ALFq",
	})

	console.log( tablespace_location )

	try {
		const logical_tablespace_creation = await account_handling_client.queryArray( `CREATE TABLESPACE ${ logical_spacename } location '${ tablespace_location }'` );
		console.log( "OK - création du tablespace dédié au compte" )
	} catch( e ){
		console.log( "KO - création du tablespace dédié au compte. Erreur : " )
		console.log( e )
	}

	try {
		let role_creation = await account_handling_client.queryArray( `CREATE ROLE ${ role_name } WITH LOGIN CREATEROLE NOSUPERUSER NOCREATEDB NOREPLICATION NOBYPASSRLS INHERIT PASSWORD '${ user_password }' IN ROLE  ${ group }` );
		console.log( "OK - création du rôle pour le créateur du compte" )
	} catch( e ) {
		console.log( "KO - création du rôle pour le créateur du compte. Erreur : " )
		console.log( e )
	}

	try {
		let database_creation = await account_handling_client.queryArray( "CREATE DATABASE " + logical_spacename + " TABLESPACE " + logical_spacename + " TEMPLATE " + template + " OWNER " + role_name + " STRATEGY WAL_LOG IS_TEMPLATE FALSE" );
		
		console.log( "OK - création de la BDD dédiée au compte" )
	} catch( e ){
		console.log( "KO - création de la BDD dédiée au compte. Erreur : " )
		console.log( e )
	}
	//
	// granting is not necessary, as the user is the owner. So benefits by default of all privileges on db and its objects.gT
	// let role_privileges_db = await account_handling_client.queryArray( "GRANT CONNECT ON DATABASE $name TO ROLE $role_name", { name: logical_name, role_name} );
	
	await account_handling_client.end()
}
