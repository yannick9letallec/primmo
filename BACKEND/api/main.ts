import { Application, Router } from "https://deno.land/x/oak/mod.ts";
import { oakCors } from "https://deno.land/x/cors/mod.ts";
import { Client } from "https://deno.land/x/postgres/mod.ts";
import { setCookie, getCookies } from "https://deno.land/std/http/cookie.ts";
import { multiParser, Form, FormFile } from 'https://deno.land/x/multiparser/mod.ts'
// import { MultipartReader } from "https://deno.land/std/mime/mod.ts";

import { envoyerEmailValidationCreationCompte } from "./send_email_for_account_validation.ts"
import { createTablespaceOnDisk } from "./tablespace_prepare.ts"
import { creerCheminPourGED } from "./ged_prepare.ts"
import { finaliserCreationCompteDB } from "./creationCompteDB.ts";
import * as env from "./envVars.ts";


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
		const ua = context.request.headers.get('User-Agent');
		let resp = { user: user.rows[0] }
		resp.user.session = {
			is_logged: true, 
			started_at: new Date(),
			ua_connected: ua
		}
		
		context.cookies.set( "a_try", "a_value of text", { sameSite: "lax" } ) 
		context.response.body = resp
	} else {
		// LOG INTERNE : impossible 
		console.log( 'Function : LOGIN : IMPOSSIBLE !' )
	}


})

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
		     
			let email = val.email, 
				pwd = val.pwd

			await unlogged_client.connect()
			
			const email_result = await unlogged_client.queryArray( "select * from utilisateur where email = '" + email + "'");
			console.log( email_result.rows.length )

			if( email_result.rows.length === 0 ){
			
				console.log( "OK : NO EMAIL : RECORDING USER, ACCOUNT & SENDING MAIL FOR VALIDATION ..." )
				// OK ajout compte / utilisateur / debut procédure vérification email
				
				// création compte
				let insert_data_compte = "FINIR', 1, 2"    
				const compte_ajout = await unlogged_client.queryArray( "insert into compte ( label, fk_type_compte, fk_statut_compte ) values( " + insert_data_compte + ") returning id_compte");
				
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
	context.response.body = "FIN - OK- Creer compte"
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

					// 1 - on marque le mail comme valide
					const email_validation = await unlogged_client.queryArray( "update validation_email set is_valid = true where uuid = '" + val.uuid + "'" );

					// 2 - création du tablespace ( FS & DB )
					let info_user = await unlogged_client.queryArray( "select id_utilisateur, fk_compte, password from utilisateur u join validation_email v on u.email = v.email where v.uuid = '" + val.uuid + "'" );
					console.log ( info_user )

					let ulid_user = info_user.rows[0][0],
						ulid_compte = info_user.rows[0][1],
						user_password = info_user.rows[0][2]

					let tablespace_name = ( "PRIMMO_" + ulid_compte ).toUpperCase()
					await createTablespaceOnDisk( tablespace_name, unlogged_client ) 

					// 3 - On crée le chemin pour la GED
					await creerCheminPourGED( ulid_compte )

					// 4 - on finalise les opérations côtés BDD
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
		const b = await context.request.body.json()

		const arr = [];
		( { label: arr[0],		
			 fk_type_actif: arr[1],
			 fk_groupe_physique: arr[2],
			 numero_interne: arr[3],
			 adresse: arr[4],
			 surface: arr[5],
			 surface_carrez: arr[6],
			 est_en_demembrement: arr[7],
			 est_copropriete: arr[8],
			 est_monument_historique: arr[9],
			 a_permis_de_louer: arr[10], 
			 compte_caf_bailleur: arr[11],
			 ts_date_achat: arr[12],
			 reference_cadastrale: arr[13],
			 numero_fiscal: arr[14],
			 note: arr[15] } = b )

		const { fk_type_exploitation,
			 fk_type_detention } = b

		if( !arr[1] ) arr[1] = 1 // type actif = immeuble
		/*
		if( !arr[2] ) arr[2] = null // 
		if( !arr[4] ) arr[4] = null // 
		if( !arr[5] ) arr[5] = null // 
		if( !arr[6] ) arr[6] = null // 
		if( !arr[7] ) arr[7] = false // 
		if( !arr[8] ) arr[8] = false // 
		if( !arr[9] ) arr[9] = false // 
		if( !arr[10] ) arr[10] = false // 
		if( !arr[11] ) arr[11] = null // 
		if( !arr[12] ) arr[12] = null // 
		*/
		if( !arr[13] ) arr[13] = null // 
		console.log( b, arr, ...arr )

		const actif_insert_result = await logged_client.queryArray( "INSERT INTO PATRIMOINE.ACTIF ( label, fk_type_actif, fk_groupe_physique, numero_interne, adresse, surface, surface_carrez, est_en_demembrement, est_copropriete, est_monument_historique, a_permis_de_louer, compte_caf_bailleur, ts_date_achat, reference_cadastrale,  numero_fiscal, note  ) VALUES ( $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16 ) RETURNING * ", arr )

		console.log( actif_insert_result )

		const id_actif = actif_insert_result.rows[0][0] 

		if( fk_type_exploitation ){
			const type_exploitation_insert_result = await logged_client.queryArray( "INSERT INTO PATRIMOINE.LIEN_TYPE_EXPLOITATION_ACTIF ( id_type_exploitation, id_actif ) VALUES ( $1, $2 ) RETURNING * ", [ fk_type_exploitation, id_actif ] )

			console.log( type_exploitation_insert_result )
		}

		if( fk_type_detention ){
			const type_detention_insert_result = await logged_client.queryArray( "INSERT INTO PATRIMOINE.LIEN_TYPE_DETENTION_ACTIF  ( id_type_detention, id_actif ) VALUES ( $1, $2 ) RETURNING * ", [ fk_type_detention, id_actif ] )
		}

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
 * MODULE LOCATAIRE
 *
 *
 */
	.get( '/locataire/lister-situation-pro', async ( context ) => {
		console.log( 'Route : Locataire Lister Situation Pro' )

		const list_result = await logged_client.queryObject( "SELECT * FROM LOCATION.LOCATAIRE_SITUATION_PRO" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/locataire/lister-statut-interne', async ( context ) => {
		console.log( 'Route : Locataire Lister Statut Interne' )

		const list_result = await logged_client.queryObject( "SELECT * FROM LOCATION.LOCATAIRE_STATUT_INTERNE" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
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

		const list_result = await logged_client.queryObject( "SELECT e.*, c.id_categorie, c.label as label_categorie FROM SE.EQUIPEMENT e INNER JOIN se.categories_equipement c ON e.fk_categorie_equipement = c.id_categorie;" );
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
		let b = await context.request.body.formData()
		console.log( b )

		const label = b.get( 'label' ) 
		const COMPTE = b.get( 'COMPTE' ) 
		const associer = b.get( 'associer' ) 
		const domaine = b.get( 'domaine' ) || 5 // equipement
		const marque= b.get( 'marque' ) || null
		const id_etat = b.get( 'etat' ) || null
		const reference = b.get( 'reference' ) || null
		const vendu_par = b.get( 'vendu_par' ) || null
		const numero_serie = b.get( 'numero_serie' ) || null
		const prix_achat = b.get( 'prix_achat' ) || null
		const date_achat = b.get( 'date_achat' ) || null
		const date_mise_en_service = b.get( 'date_mise_en_service' ) || null
		const est_entretient_obligatoire = b.get( 'est_entretient_obligatoire' ) ?? false
		const fk_periodicite_entretient = b.get( 'fk_periodicite_entretient' ) || null
		const fk_categorie_equipement = b.get( 'fk_categorie_equipement' ) || null
		const note = b.get( 'note' ) || null
		const groupes_physiques = b.get( 'groupes_physiques' ) || null
		const actif = b.get( 'actif' ) || null

		const documents = [ ...b.entries()].filter( k => k[0].startsWith( 'file_' ) )

		console.log( label )

		if( documents.length ){
			console.log( documents )
			// Extraction des types de document ...
			documents.forEach( ( e, i ) => {
				console.log( e, i )
				e.push( b.get( e[ 1 ].name ) )
			})
			console.log( documents )
			//
			// 1 - ecriture sur disque
			const docmentsSontEnregistres: boolean = ajouterDocuments( COMPTE, domaine, documents )

		} else {
			console.log( `Objet métier : ${domaine} : pas de Documents envoyés` )
		}

		/*
		const transaction = logged_client.createTransaction("tx_equipement", {
			isolation_level: "repeatable_read",
		});
		await transaction.begin()
		*/

		try {
			const insert_equipement = await logged_client.queryArray({
			       text: `INSERT INTO SE.EQUIPEMENT( label, vendu_par, marque, reference, numero_serie, prix_achat, date_achat, date_mise_en_service, est_entretient_obligatoire, fk_periodicite_entretient, note, fk_categorie_equipement ) VALUES ( $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12 ) RETURNING id_equipement `,
			       args: [ label, vendu_par, marque, reference, numero_serie, prix_achat, date_achat, date_mise_en_service, est_entretient_obligatoire, fk_periodicite_entretient, note, fk_categorie_equipement ]
			});

			const last_inserted_equipement = insert_equipement.rows[0][0]
			console.log( 'Equipement : Dernier insert : ' + last_inserted_equipement )

			const equipementEstEnregistre: boolean = true

			if( id_etat ){
				console.log( "Un état est à associer à l'équipement ... " )
				try {
					const insert_etat_suivi = await logged_client.queryArray( `INSERT INTO SE.SUIVI_EQUIPEMENT_ETAT ( fk_id_equipement, fk_etat_equipement ) VALUES ( $1, $2 ) RETURNING id_suivi`, [ last_inserted_equipement, id_etat ] );
				} catch( e ){
					console.error( e )
				}
			}

			if( associer === "true" ){
				console.log( "L'équipement est à associer" )
			} else {
				console.log( '! Ne pas Associer' )
			}

			// await transaction.commit()
		} catch( e ) {
			console.log( "KO : ajout equipement : " + e )
			const equipementEstEnregistre: boolean = false


			// await transaction.rollback()
		} finally {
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
 * DOCUMENTS
 *
 *
 */
router
	.get( '/document/lister-types', async ( context ) => {
		console.log( 'Route : Document Lister Types' )
		console.dir( context.request.url.searchParams.get( 'domaine' ) )
		
		const d = context.request.url.searchParams.get( 'domaine' ) 

		const list_result = await logged_client.queryObject( "SELECT id_type_document, label FROM DOCUMENT.TYPES_DOCUMENT WHERE fk_domaine=$1 OR fk_domaine IS NULL", [ d ] );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})
	.post( '/document/upload', async ( context ) => {
		console.log( 'Route : Document(s) UPLOAD' )
		console.dir( context.request )

		let b = await context.request.body.formData() 
		console.dir( b )

		// let multi = multiParser( b )
		// console.log( multi )


		let content_type = context.request.headers.get( "content-type" )
		let boundary = content_type.split( ";" )[1].split('=')[1] 

		console.log( context.request.headers.get( "content-length" ), content_type, boundary  )

		b.set( 'rnad', 'Un changement, une mutation, voire une transformation !' )
		console.log( b instanceof FormData )
		
		context.state = { oneVar: '001V' }
		console.dir( context )

		console.log( 'KEYS :' )
		console.log( b.keys() )
		console.log( 'ENTRIES :' )
		console.log( b.entries() )

		for( let val of b.entries() ){
			console.log( val[0], val[1].name ) 
			console.log( val[1] )

			if( val[1] instanceof File ){

				console.log( "-----------" )
				const fr = new FileReader()
				fr.onload = async ( evt ) => {
					console.dir( evt )
					console.log( evt.target.result )

					try {
						const data = await new Uint8Array ( evt.target.result )
						await Deno.writeFile( '/media/PRIMMO/01HWZSYZF8JE6V7WQRN6R0QWZ7/' + val[1].name, data ) ;
					} catch ( e ){
						console.log( "[KO] : ERREUR DANS L'AJOUT DE DOCUMENTS ...: ", e )
					}
				}
				fr.readAsArrayBuffer ( val [1] )

				console.dir( fr )
				console.log( "-----------" )

				const encoder = new TextEncoder()
				const content = encoder.encode( 'content' )
				

				console.log( await val[1].arrayBuffer() ) //, typeof val[1] )
			} else {
				console.log( '-----' )
			}
		}

		context.response.body = "DOCUMENT : [OK] : AJOUTER : FIN"
	})
	// TEST :
	.post( '/document/ajouter', async ( context ) => {

		console.log( 'Route : Document Ajouter' )
		let b = await context.request.body.formData()
		const reader = await b.value?.read()

		console.dir( reader  )
		console.dir( b )
		console.dir( b.get( 'myF' ))


		const keys = Object.keys( b.get( 'myF' ) )
		keys.forEach( (k) => {
			console.log( '----------------' )
			console.log( k )
		}) 


		// 1 - récuperer le fichier
		// 2 - le copier qqe part ( /tmp par ex )
		// const encoder = new TextEncoder().encode( b.get( 'myF' ) )
		// const content = await Deno.writeFile( '/tmp/primmo_test_to_drop_2', encoder )
		// // const content = await Deno.writeFile( '/tmp/primmo_test_to_drop_2', encoder )
		// await Deno.writeFile( '/tmp/essai_copy_document', content )

		context.response.body = "DOCUMENT : [OK] : AJOUTER : FIN"
	})


/*
 * DIVERS
 *
 *
 */
router
	.get( '/lister-types-detention', async ( context ) => {
		console.log( 'Route : Lister Types Detention' )

		const list_result = await logged_client.queryObject( "SELECT * FROM PATRIMOINE.TYPE_DETENTION" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

router
	.get( '/lister-types-exploitation', async ( context ) => {
		console.log( 'Route : Lister Types Exploitation' )

		const list_result = await logged_client.queryObject( "SELECT * FROM PATRIMOINE.TYPE_EXPLOITATION" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})


/*
 *
 * HELPERS
 *
 * */
async function ajouterDocuments( compte, domaine, documents ): boolean {
	console.log( "FUNCTION : Debut : Ajouter Documents" )
	console.dir( compte, documents )
	
	let prepa = "$",
		args = []

	documents.forEach( async ( e, i, a ) => {
		try {

				const fr = new FileReader()

				fr.onload = async ( evt ) => {
					console.dir( evt )
					console.log( evt.target.result )

					prepa += `${ i + 1 }, ` 
					args.push( [ domaine, e[1].name ] )

					try {
						let chemin = env.path_ged + '/' + compte + '/' + domaine + '/' + e[1].name

						console.log( "1 - FS Ops : Copie du fichier : " + chemin )
						const data = await new Uint8Array ( evt.target.result )
						await Deno.writeFile( chemin, data ) ;


						console.log( "2 - DB Ops : Enregistrement du fichier : " + chemin )
						const insert_documents = await logged_client.queryArray({
							text: `INSERT INTO DOCUMENT.DOCUMENT ( fk_domaine, fk_type_document, label, chemin ) VALUES ( $1, $2, $3, $4 )`,
							args: [ domaine, e[2], documents[0][1].name, chemin ]
						})

					} catch ( e ){
						console.log( "[KO] : ERREUR DANS L'AJOUT DE DOCUMENTS ...: ", e )
					}
				}
				fr.readAsArrayBuffer ( e[1] )

				console.dir( fr )

			return true
		} catch( e ){
			console.log( "KO : Ajout Document : " + e )
			return false
		}


	})
	console.log( "FUNCTION : Fin : Ajouter Documents" )
}

app.use( router.routes() )
app.use( router.allowedMethods() )

//
await app.listen( { port: 7000 } )
