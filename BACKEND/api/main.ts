import { Application, Router } from "https://deno.land/x/oak/mod.ts";
import { oakCors } from "https://deno.land/x/cors/mod.ts";
import { Client } from "https://deno.land/x/postgres/mod.ts";
import { setCookie, getCookies } from "https://deno.land/std/http/cookie.ts";
import { envoyerEmailValidationCreationCompte } from "./send_email_for_account_validation.ts"
import { createTablespaceOnDisk } from "./tablespace_prepare.ts"
import { finaliserCreationCompteDB } from "./creationCompteDB.ts";

// PG unlogged Client ( shared between unlogged routes / route querying generic DB )
const unlogged_client = new Client({
	user: "primmo_unlogged_user",
	database: "primmo_generic_db",
	hostname: "127.0.0.1",
	port: 5432,
	password: "^X$P4BImz3JZV$#%2yau",
})

const logged_client = new Client({
	user: "a@gmail.com",
	database: "primmo_01hwzsyzf8je6v7wqrn6r0qwz7",
	hostname: "127.0.0.1",
	port: 5432,
	password: "azerty",
})

const app = new Application();

// CORS
app.use(
  oakCors({
    origin: "http://localhost:4201",
    optionsSuccessStatus: 200,
    methods: "POST, OPTIONS",
  }),
);

const router = new Router()
router.get( '/', ( context ) => {
	console.log( ' START --------------' )
	console.log( context )
	console.log( ' END --------------' )

	context.response.body = "BIM"

})

/*
 * MODULE LOGIN COMPTES
 *
 */
router.post( '/login', async ( context ) => {
	console.log( 'ROUTE : LOGIN' )

	let b = await context.request.body.json()

	let { log, pwd } = b

	const user = await unlogged_client.queryObject( "select id_utilisateur, login, password, fk_compte as compte, fk_role_compte  from utilisateur u INNER JOIN role_compte r on u.fk_role_compte = r.id_role_compte where u.login = $1 AND u.password = $2", [ log, pwd ] )
	
	console.dir ( 'USER : ' )
	console.dir ( user )

	let nb_row = user.rowCount

	// Gestion du résultat
	if( nb_row === 0 ){
		// UI : no results -- no connection !
		context.response.body = undefined
	} else if ( nb_row > 1 ){
		// LOG INTERNE : plusieurs utilisateurs trouvés
	} else if ( nb_row === 1 ){
		// UI : un utilisateur trouvé
		let resp = { user: user.rows[0],
			session: { 
				is_logged: true 
			}
		}
		context.response.body = resp
	} else {
		// LOG INTERNE : impossible 
		console.log( 'Function : LOGIN : IMPOSSIBLE !' )
	}


})

const router_2 = new Router()
/*
 * 
 * MODULE COMPTES
 *
 */
router.post( '/createAccount', async ( context ) => {
	console.log( 'CREER COMPTE' )

	context.request.body.json()
		.then( async ( val ) => {
			console.log( val ) 
		     
			let email = val.email, pwd = val.pwd

			await unlogged_client.connect()
			
			const email_result = await unlogged_client.queryArray( "select * from utilisateur where email = '" + email + "'");
			console.log( email_result.rows.length )

			if( email_result.rows.length === 0 ){
			
				console.log( "OK : NO EMAIL : RECORDING USER, ACCOUNT & SENDING MAIL FOR VALIDATION ..." )
				// OK ajout compte / utilisateur / debut procédure vérification email
				
				// création compte
				let insert_data_compte = "'NOM DE COMPTE A DEFINIR', 1, 2"    
				const compte_ajout = await unlogged_client.queryArray( "insert into compte ( label_compte, fk_type_compte, fk_statut_compte ) values( " + insert_data_compte + ") returning id_compte");
				
				let fk_compte = compte_ajout.rows[ 0 ]

				// création utilisateur
				// default role_compe = 1 = administrateur ( TODO : créer un rôle CREATEUR ? )
				let insert_data_utilisateur = `'${email}', '${email}', '${pwd}', '${fk_compte}', 1`    

				console.log( compte_ajout.rows[ [ [ [ 0 ] ] ] ], insert_data_utilisateur )
				const email_ajout = await unlogged_client.queryArray( "insert into utilisateur ( login,email, password, fk_compte, fk_role_compte ) values ( " + insert_data_utilisateur + " ) ");

				// on enregistre ce token avec une durée de validité par défaut
				const email_UUID = crypto.randomUUID();
				// le token est généré côté DB
				// la durée de validation est gérée côté DB
				const insert_validation_email = await unlogged_client.queryArray( `insert into validation_email ( email, uuid ) values ( '${email}', '${email_UUID}' ) `);
				

				// on envoi le mail de vérification
				envoyerEmailValidationCreationCompte( email, email_UUID )

			} else if( email_result.rows.length === 1 ){
			
				// erreur le mail déjà connu 
				console.log( "KO - EMAIL DEJA ENREGISTRE" )
			
			} else if ( email_result.rows.length > 1 ){
			       // erreur à loggé avec notification administrateur
				console.log( "KO - Un pb est survenu. Merci de contacter votre administrateur." )

			}	

			await unlogged_client.end()
		})
		.catch( err => console.log( err ) )
		



	// console.log( context.request.body( {type: "form-data" } ).value )
	context.response.body = "FIN - Creer compte"
})

router.post( '/validerTelephone', ( context ) => {
	console.log( 'VALIDER TELEPHONE' )

	context.request.body.json()
		.then( val =>  console.log( val ) )
		.catch( err => console.log( err ) )

	// console.log( context.request.body( {type: "form-data" } ).value )
	context.response.body = "FIN - valider téléphone"
})

router.post( '/validerBiometrie', ( context ) => {
	console.log( 'VALIDER Biométrie' )

	context.request.body.json()
		.then( val =>  console.log( val ) )
		.catch( err => console.log( err ) )

	// console.log( context.request.body( {type: "form-data" } ).value )
	context.response.body = "FIN - valider Biométrie"
})

router.post( '/validerEmail', ( context ) => {
	console.log( 'VALIDER EMAIL' )

	context.request.body.json()
		.then( async( val ) =>  {
			console.log( val )
			let d = new Date().toISOString()

			// cas de multi-validation
			const email_revalidation = await unlogged_client.queryArray( "select is_valid from validation_email where uuid = '" + val.uuid + "' and is_valid" );
		

			console.log( email_revalidation )
			if( email_revalidation.rowCount > 0 ){
				console.log( "KO - Email déjà validé" )
				// context.response.body = "Votre adresse email est déjà validée."
			} else {

				// 1 - on recherche le uuid et on check le delai
				const email_validation = await unlogged_client.queryArray( "select email, uuid from validation_email where uuid = '" + val.uuid + "' and not is_valid and '" + d + "' between ts_creation and ts_delai" );
				console.dir( email_validation )
				
				console.log( email_validation.rows[0] )

				let rows = email_validation.rowCount
				// TODO : décomposer la recherche ( email ?, UUID ? , validité délai ?
				// pour remonter une erreur plus pertinente ( côté client ? ou côt back )
				// cas d'erreur
				if( rows === 0 ){
					console.log( "KO - Auncun email n'est en attente de validation" )

					/* context.response.body = "Validation d'email impossible. <br /> \
						Merci de renouveler la procédure. <br /> \
						( Vous avez soit dépassé le délai d'attente, soit les données fournies sont invalides )"
					       */
				// cas OK
				} else if ( rows === 1 ) {
					console.log( "OK - Un email est bien en attente de validation" )

					let email = 'a@gmail.com' //email_revalidation.rows[0][0]

					// on marque le mail comme valide
					const email_validation = await unlogged_client.queryArray( "update validation_email set is_valid = true where uuid = '" + val.uuid + "'" );
					// création du tablespace ( FS & DB )
					let info_user = await unlogged_client.queryArray( "select id_utilisateur, fk_compte, password from utilisateur u join validation_email v on u.email = v.email where v.uuid = '" + val.uuid + "'" );
					console.log ( info_user )

					let ulid_user = info_user.rows[0][0],
						ulid_compte = info_user.rows[0][1],
						user_password = info_user.rows[0][2]

					let tablespace_name = ( "PRIMMO_" + ulid_compte ).toUpperCase()
					await createTablespaceOnDisk( tablespace_name, unlogged_client ) 


					// on finalise les opérations côtés BDD
					// ajout role / tablespace et bdd ( based on template ) 
					await finaliserCreationCompteDB( ulid_compte,ulid_user, user_password )

				} else if ( rows > 1 ){
					console.log( "KO Critique - !!!  Plusieurs emails sont en attente validation avec le même token." )
				}
				// 2.0 - si ko > erreur tentative de fraude / usurpation ...
				// 2.1 - si ok > on marque le champ is_valid à true
			
			}

		})
		.catch( err => console.log( err ) )

	// console.log( context.request.body( {type: "form-data" } ).value )
	context.response.body = "FIN - valider email"
})

router.post( '/validerCompte', ( context ) => {
	console.log( 'Route : VALIDER COMPTE' )

	context.request.body.json()
		.then( val =>  console.log( val ) )
		.catch( err => console.log( err ) )

	// console.log( context.request.body( {type: "form-data" } ).value )
	context.response.body = "FIN - valider compte"
})


/* MODULE GROUPE LOGIQUE * */
router
	.get( '/groupe-logique/lister', async ( context ) => {
		console.log( 'Route : Groupe Logique Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM PATRIMOINE.GROUPE_LOGIQUE" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})
	.post( '/groupe-logique/ajouter', async ( context ) => {
		console.log( 'Route : Groupe Logique Ajouter' )
		
		let data = await context.request.body.json() 
		console.log( data )

		let { label, note, fk_appartient_a } = data 
		console.log( label, note, fk_appartient_a )

		fk_appartient_a = fk_appartient_a || null

		await logged_client.connect()
	
		// permet de gérer une tentative de doublonnage
		try {
			const insert_result = await logged_client.queryArray( "INSERT INTO PATRIMOINE.GROUPE_LOGIQUE ( label, note, fk_appartient_a ) VALUES ( $1, $2, $3 ) RETURNING label", [ label, note, fk_appartient_a ] );

		console.log( insert_result.rows )
		// returning label field
		context.response.body = insert_result.rows[0][0]

		} catch( e ){
			console.log( e )
			context.response.body = "ERROR - Duplicates"
		}

	})
	.post( '/groupe-logique/modifier', async ( context ) => {
		console.log( 'Route : Groupe Logique Modifier' )
	})
	.post( '/groupe-logique/supprimer', async ( context ) => {
		console.log( 'Route : Groupe Logique Suprimmer' )

		let id = await context.request.body.text()
		console.log( id )

		try {
			const sup = await logged_client.queryArray( "DELETE FROM PATRIMOINE.GROUPE_LOGIQUE WHERE id_groupe_logique=$1 RETURNING id_groupe_logique, label", [ id ] );

		console.log( sup )
		// returning label field
		context.response.body = sup.rows[0]

		} catch( e ){
			console.log( e )
			context.response.body = "ERROR - Suppression Groupe Logique impossible"
		}

	})


/* 
 * MODULE GROUPE PHYSIQUE 
 * 
 */
router
	.get( '/groupe-physique/lister', async ( context ) => {
		console.log( 'Route : Groupe Physique Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM PATRIMOINE.GROUPE_PHYSIQUE" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/groupe-physique/lister-types', async ( context ) => {
		console.log( 'Route : Types Groupe Physique Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM PATRIMOINE.TYPES_GROUPE_PHYSIQUE" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	await router.post( '/groupe-physique/ajouter', async ( context ) => {
		console.log( 'Route : Groupe Physique Ajouter' )

		let b = await context.request.body.json() 

		console.log( b )

		let { label, 
			note, 
			fk_appartient_a,
		        fk_type_groupe_physique
		} = b

		console.log( label, note, fk_appartient_a, fk_type_groupe_physique )

		await logged_client.connect()
	
		const insert_result = await logged_client.queryArray( "INSERT INTO PATRIMOINE.GROUPE_PHYSIQUE ( label, fk_type_groupe_physique, note, fk_appartient_a ) VALUES ( $1, $2, $3, $4 ) RETURNING * ", [ label, fk_type_groupe_physique, note, fk_appartient_a ] );

		context.response.body = "FIN - Groupe Physique Ajout"
	})
	.post( '/groupe-physique/modifier', async ( context ) => {
		console.log( 'Route : Groupe Physique Modifier' )
	})
	.post( '/groupe-physique/supprimer', async ( context ) => {
	console.log( 'Route : Groupe Physique Suprimmer' )

	let id = await context.request.body.text()
	console.log( id )

	try {
		const sup = await logged_client.queryArray( "DELETE FROM PATRIMOINE.GROUPE_PHYSIQUE WHERE id_groupe_physique=$1 RETURNING id_groupe_physique, label", [ id ] );

	console.log( sup )
	// returning label field
	context.response.body = sup.rows[0]

	} catch( e ){
		console.log( e )
		context.response.body = "ERROR - Suppression Groupe Physique impossible"
	}

})

/*
 * MODULE ACTIFS
 *
 *
 */
router
	.get( '/actif/lister', async ( context ) => {
		console.log( 'Route : Actif Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM PATRIMOINE.ACTIF" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/actif/lister-types', async ( context ) => {
		console.log( 'Route : Types Actif Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM PATRIMOINE.TYPES_ACTIF" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	await router.post( '/actif/ajouter', async ( context ) => {
		console.log( 'Route : Actif Ajouter' )
		console.log( context.request.body( { type: 'json' } ))

		// await logged_client.connect()
	
		//const insert_result = await logged_client.queryArray( "INSERT INTO PATRIMOINE.GROUPE_LOGIQUE ( label, note, fk_appartient_a ) VALUES ( $1, $2, $3 ) RETURNING * ", label, note, appartient_a );
		context.response.body = "FIN - Actif Ajout"
	})
	.post( '/actif/modifier', async ( context ) => {
		console.log( 'Route : Actif Modifier' )
	})
	.post( '/actif/supprimer', async ( context ) => {
	console.log( 'Route : Actif Suprimmer' )

	let id = await context.request.body.text()
	console.log( id )

	try {
		const sup = await logged_client.queryArray( "DELETE FROM PATRIMOINE.ACTIF WHERE id_actif=$1 RETURNING id_actif, label", [ id ] );

	console.log( sup )
	// returning label field
	context.response.body = sup.rows[0]

	} catch( e ){
		console.log( e )
		context.response.body = "ERROR - Suppression Actif impossible"
	}

	})


/*
 * Schema SE ( Services & Equipement )
 * EQUIPEMENT 
 *
 *
 */
router
	.get( '/equipement/lister', async ( context ) => {
		console.log( 'Route : Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM SE.EQUIPEMENT" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/equipement/lister-categories', async ( context ) => {
		console.log( 'Route : Catégories Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM SE.CATEGORIES_EQUIPEMENT" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/equipement/lister-etats', async ( context ) => {
		console.log( 'Route : Etats Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM SE.ETAT_EQUIPEMENT" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/equipement/lister-periodes-entretient', async ( context ) => {
		console.log( 'Route : Périodes Entretient Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM SE.PERIODICITE_ENTRETIENT" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.post( '/equipement/ajouter', async ( context ) => {
		console.log( 'Route : Equipement Ajouter, plus Ajout Etat Equipement' )
		// 3 STEPS :
		// 	1 - insert into equipement
		// 	2 - insert into etat
		// 	3 - insert association ( actif ou groupe physique ( partitionner sur acctifs ))
		let b = await context.request.body.json()
		 console.log( b )

		let { label, 
			marque = "", 
			reference = '', 
			numero_serie = '',
		       	prix_achat = '', 
			date_achat = '', 
			date_mise_en_service = '', 
			est_entretient_obligatoire = false, 
			fk_periodicite_entretient = '', 
			fk_categorie_equipement = '', 
			note = ''} = b

/*
			if( b.periodicite_entretient ){
				console.log( b.periodicite_entretient )
				var periodicite_entretient =  b.periodicite_entretient.id_periodicite
			}	 
			if( b.fk_categorie_equipement ){
				console.log( b.fk_categorie_equipement )
				var fk_categorie_equipement =  b.fk_categorie_equipement.id_categorie
			}	 
			if( b.etat ){
				var id_etat =  b.etat.id_etat
			}
*/

		console.log( label )

		await logged_client.connect()
	
		const insert_equipement = await logged_client.queryArray( "INSERT INTO SE.EQUIPEMENT( label, marque, reference, numero_serie, prix_achat, date_achat, date_mise_en_service, est_entretient_obligatoire, fk_periodicite_entretient, note, fk_categorie_equipement ) VALUES ( $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11 ) RETURNING * ", [ label, marque, reference, numero_serie, prix_achat, date_achat, date_mise_en_service, est_entretient_obligatoire, fk_periodicite_entretient, note, fk_categorie_equipement ]);
		
		let id_equipement = insert_equipement.rows[0][0]
		console.log( insert_equipement )
		console.log( id_equipement )

		const insert_etat = await logged_client.queryArray( "INSERT INTO SE.SUIVI_EQUIPEMENT_ETAT( fk_id_equipement, fk_etat_equipement, note ) VALUES ( $1, $2, $3 ) RETURNING * ", [ id_equipement, id_etat, note ]);

		if( b.associer ){
			console.log( 'Associer' )
		} else {
			console.log( '! Ne pas Associer' )
		}
		context.response.body = "FIN - Equipement Ajout"
	})
	.post( '/equipement/modifier', async ( context ) => {
		console.log( 'Route : Equipement Modifier' )
	})
	.post( '/equipement/supprimer', async ( context ) => {
	console.log( 'Route : Equipement Suprimmer' )

	let id = await context.request.body.text()
	console.log( id )

	try {
		const sup = await logged_client.queryArray( "DELETE FROM SE.EQUIPEMENT WHERE id_equipement=$1 RETURNING id_equipement, label", [ id ] );

	console.log( sup )
	// returning label field
	context.response.body = sup.rows[0]

	} catch( e ){
		console.log( e )
		context.response.body = "ERROR - Suppression Equipement impossible"
	}

	})

/*
 * DIVERS
 *
 *
 */
router
	.get( '/lister-types-detention', async ( context ) => {
		console.log( 'Route : Lister Types Detention' )

		const list_result = await logged_client.queryObject( "SELECT * FROM PATRIMOINE.TYPES_DETENTION" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

router
	.get( '/lister-types-exploitation', async ( context ) => {
		console.log( 'Route : Lister Types Exploitation' )

		const list_result = await logged_client.queryObject( "SELECT * FROM PATRIMOINE.TYPES_EXPLOITATION" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

app.use( router.routes() )
app.use( router.allowedMethods() )

//
await app.listen( { port: 7000 } )
