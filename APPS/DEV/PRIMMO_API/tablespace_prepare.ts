// recupération des arguments du scripts et préparation des variables
const pg_tablespace_dir = '/var/lib/pgsql/pg_tblspc/'


// scripts utils
async function createDir( dir ){
	console.log( "CREATE DIR" )
	const command_mkdir = new Deno.Command( "sudo", {
	  args: ["mkdir", dir]
	})

	const { code, stdout, stderr } = await command_mkdir.output();
	logCommand( code, stdout, stderr )

	if( code !== 0 ) closeScript( stderr )
	console.log( "NEXT ..." )
}

// MKDIR OK
async function updateOwnership( user = "postgres", group = "postgres", dir ){
	console.log( "MUTING DIR OWNERSHIP" )
	// go for ownership )
	const command_chown = new Deno.Command( "sudo", {
	  args: ["chown", "-R", `${user}:${group}`, dir]
	})

	const { code, stdout, stderr } = await command_chown.output();
	logCommand( code, stdout, stderr )

	if( code !== 0 ) closeScript( stderr )
	console.log( "NEXT ..." )
}

async function updateDirRights( mode, dir ){
	console.log( "MUTING DIR RIGHTs" )

	const command_chmod = new Deno.Command( "sudo", {
	  args: ["chmod", "-R", mode, dir]
	})

	const { code, stdout, stderr } = await command_chmod.output();
	logCommand( code, stdout, stderr )

	if( code !== 0 ) closeScript( stderr )
	console.log( "NEXT ..." )
}

function logCommand( code, stderr, stdout){
	console.log(  "\t", code, new TextDecoder().decode( stderr ), new TextDecoder().decode( stdout ) ) 
}

function closeScript( stderr ){
	console.log( new TextDecoder().decode( stderr ) )
}

export async function createTablespaceOnDisk( account_id, db_client ){
	let tablespace_compte_path = pg_tablespace_dir + account_id 

	// 1 - creation du repértoire pour le tablespace
	await createDir( tablespace_compte_path )

	// 2 - si OK, modification du duet owner:group
	await updateOwnership( undefined, undefined, tablespace_compte_path )

	// 3 - si OK, modification des droits ( mode )
	await updateDirRights( "770", tablespace_compte_path )

}
