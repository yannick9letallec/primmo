export async function creerCheminPourGED( ulid_compte ){
	// PATH GED
	console.log( "F: Creation chemin pour GED dédiée au Compte" )

	let base_path_ged = '/media/PRIMMO/' + ulid_compte + "/"

	let pathes_ged = [ 'patrimoine/groupes_physiques',
		'patrimoine/grouipes_logiques',
		'patrimoine/actifs',
		'locataires',
		'equipements',
		'documents',
		'banettes',
		'inventaires',
		'TEST'
	]

	try {
		pathes_ged.forEach( async ( p ) => {
			try {
				let path = base_path_ged + p
				const path_ged_creation = await Deno.mkdir( path, { recursive: true } )
				console.log( "OK - création du chemin " +  path )
			} catch( e ) {
				console.log( "KO - création du chemin " + p )
				console.log( e )
			}
		})
	} catch ( err ){
		console.log( "[KO] ! Création des chemins dédiés au stockage GED des documents du compte" )
		console.log( err )
	}
}
