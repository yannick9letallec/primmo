import { Application, Router } from "https://deno.land/x/oak/mod.ts";
import { oakCors } from "https://deno.land/x/cors/mod.ts";
import { Client, Pool } from "https://deno.land/x/postgres/mod.ts";
import { setCookie, getCookies } from "https://deno.land/std/http/cookie.ts";
import { multiParser, Form, FormFile } from 'https://deno.land/x/multiparser/mod.ts'
// import { MultipartReader } from "https://deno.land/std/mime/mod.ts";

import { envoyerEmailValidationCreationCompte } from "./send_email_for_account_validation.ts"
import { createTablespaceOnDisk } from "./tablespace_prepare.ts"
import { creerCheminPourGED } from "./ged_prepare.ts"
import { finaliserCreationCompteDB } from "./creationCompteDB.ts";
import * as env from "./envVars.ts";

import { Equipement } from "./DOMAINES/Equipement.ts";


// PG unlogged Client ( shared between unlogged routes / route querying generic DB )
const unlogged_client = new Client({
	user: "primmo_unlogged_user",
	database: "primmo_generic_db",
	hostname: "127.0.0.1",
	port: 5432,
	password: "^X$P4BImz3JZV$#%2yau",
})

let base_cx_data = {
	user: "a@gmail.com",
	database: "primmo_01hwzsyzf8je6v7wqrn6r0qwz7",
	hostname: "127.0.0.1",
	port: 5432,
	password: "azerty",
	connection: {
    		attempts: 3,
  	}
}
const logged_client = new Client( base_cx_data )
const pooler_client = new Pool( base_cx_data, 10 )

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

	.get( '/actif/lister-disponible', async ( context ) => {
		console.log( 'Route : Actif Lister Disponible' )

		const list_result = await logged_client.queryObject( "SELECT PATRIMOINE.ACTIF_LISTER_DISPONIBLE()" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/actif/lister-cible', async ( context ) => {
		console.log( 'Route : Actif Lister Cible' )

		const list_result = await logged_client.queryObject( `
	    with recursive groupes_physiques as ( 
			select 
				id_groupe_physique, 
			label, 
			fk_appartient_a, 
			label as path,
		       	0 as depth	
		from patrimoine.groupe_physique 
		where fk_appartient_a is null 
		union
		select 
			gp.id_groupe_physique, 
			gp.label, 
			gp.fk_appartient_a, 
			groupes_physiques.path ||  ' => ' || gp.label,
			depth + 1
		from patrimoine.groupe_physique gp 
		inner join groupes_physiques on groupes_physiques.id_groupe_physique = gp.fk_appartient_a 
	), actifs as (
	select 
		id_actif, label 
	from patrimoine.actif 
	), base_hierarchy as (  
	select 
		gp.id_groupe_physique, 
		gp.label as gp_label,
		gp.path,
		gp.depth,
		a.id_actif,
		a.label as a_label
	from groupes_physiques gp
	full outer join patrimoine.actif a on gp.id_groupe_physique = a.fk_groupe_physique
	order by gp.path asc, gp.depth desc ) 
	select 
		gp_label, 
		json_object_agg( coalesce( id_actif, 'null' ), a_label ) as liste_actifs
	from base_hierarchy 
	group by gp_label `);
	// where ( a.est_disponible OR a.est_disponible is null )
	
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
router
	.get( '/locataire/lister', async ( context ) => {
		console.log( 'Route : Locataire Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM LOCATION.LOCATAIRE" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/locataire/lister-details', async ( context ) => {
		console.log( 'Route : Locataire Lister Détails' )

		// const list_result = await logged_client.queryObject( "SELECT * FROM LOCATION.LOCATAIRE" );
		// console.log( list_result )
		context.response.body = {}
	})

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

	.post( '/locataire/ajouter', async ( context ) => {
		console.log( 'Route : Locataire Ajouter' )
		let b = await context.request.body.formData()
		console.log( b )

		const situation_pro = b.get( 'situation_pro' ) 
		const statut_interne= b.get( 'statut_interne' ) 
		const nom = b.get( 'nom' ) 
		const prenom = b.get( 'prenom' ) 
		const date_naissance = new Date( b.get( 'date_naissance' ) ).toISOString().split( "T" )[0] 
		const visa_visale = b.get( 'visa_visale' ) 
		const identifiant_caf = b.get( 'identifiant_caf' ) 
		const a_tutelle = b.get( 'a_tutelle' ) 
		const a_curatelle = b.get( 'a_curatelle' ) 
		const a_caution_personnelle = b.get( 'a_caution_personnelle' ) 
		const est_reservataire = b.get( 'est_reservataire' ) 
		const montant_reservation = b.get( 'montant_reservation' ) 
		const date_reservation = b.get( 'date_reservation' ) 
		const duree_reservation = b.get( 'duree_reservation' ) 
		const label = b.get( 'label' ) 
		const note = b.get( 'note' ) 
		const domaine = b.get( 'domaine' ) ?? 4
		const COMPTE = b.get( 'COMPTE' )

		console.log(  domaine )

		// 1 - ajouter le locataire ( SQL )
		// 2 - ajouter les documents ( SQL + FS OPs )

		let client = await pooler_client.connect()
		const loc_ins = await client.queryObject( "INSERT INTO LOCATION.LOCATAIRE ( fk_locataire_situation_pro, fk_locataire_statut_interne, nom, prenom, date_naissance, visa_visale, identifiant_caf, a_tutelle, a_curatelle, a_caution_personnelle, est_reservataire, montant_reservation, date_reservation, duree_reservation, label, note ) VALUES ( $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16  ) RETURNING id_locataire", [ situation_pro, statut_interne, nom, prenom, date_naissance, visa_visale, identifiant_caf, a_tutelle, a_curatelle, a_caution_personnelle, est_reservataire, montant_reservation, date_reservation, duree_reservation, label, note ] )
		
		const last_inserted_locataire = loc_ins.rows[0][0]

		const documents = [ ...b.entries()].filter( k => k[0].startsWith( 'file_' ) )
		console.log( documents )

		if( documents.length ){
			console.log( 'DOCUMENTS : ', documents )

			// Extraction des types de document ...
			documents.forEach( ( e, i ) => {
				console.log( "e : ", e, "i : ", i )
				e.push( b.get( e[ 1 ].name ) )
			})
			console.log( documents )
			//
			// 1 - ecriture sur disque
			const docmentsSontEnregistres: boolean = await ajouterDocuments( COMPTE, domaine, documents, last_inserted_locataire )

		} else {
			console.log( `Objet métier : ${domaine} : pas de Documents envoyés` )
		}

		context.response.body = "Locataire Ajout OK"
	})

	.post( '/locataire/modifier', async ( context ) => {
		console.log( 'Route : Locataire Modifier' )

		let id = await context.request.body.text()
	})

	.post( '/locataire/supprimer', async ( context ) => {
		console.log( 'Route : Locataire Supprimer' )

		let id = await context.request.body.text()


		try {
			const tx = logged_client.createTransaction( "suppression_locataire", {
				isolation_level: "repeatable_read"
			})
			await tx.begin()

			const documents = await tx.queryArray( "select chemin from document.document where fk_domaine=$1 and fk_libre=$2", [ 4, id ] );
			console.dir( documents )


			console.log( "Delete from LOCATION.LOCATAIRE" )
			const sup = await tx.queryArray( "DELETE FROM LOCATION.LOCATAIRE WHERE id_locataire=$1 RETURNING id_locataire", [ id ] );
			console.log( sup )

			console.log( "Delete from DOCUMENT.DOCUMENT( les documents du locataire )" )
			const sup_files = await tx.queryArray( "DELETE FROM DOCUMENT.DOCUMENT WHERE fk_domaine = $1 and fk_libre=$2 RETURNING id_document", [ 4, id ] );

			console.log( "Delete FILES ... for LOCATAIRE : ", id, documents )
			documents.rows.length > 0 ? supprimerDocuments( documents.rows.flat( Infinity ) ) : null

			await tx.commit()

			context.response.body = sup.rows[0]
		} catch( e ){
			console.log( e )
			context.response.body = "ERROR - Suppression Locataire KO"
		}

	})


/*
 * Schema Equipement )
 * EQUIPEMENT 
 *
 *
 */
router
	.get( '/equipement/lister', async ( context ) => {
		console.log( 'Route : Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT e.*, c.id_categorie, c.label as label_categorie FROM EQUIPEMENT.EQUIPEMENT e INNER JOIN equipement.categories_equipement c ON e.fk_categorie_equipement = c.id_categorie;" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/equipement/lister/:id', async ( context ) => {
		console.log( 'Route : Equipement Lister Détails' )

		let id = await context.params.id
		console.log( id )

		let client = await pooler_client.connect()

		// const eq_details = client.queryObject( "SELECT * FROM EQUIPEMENT.EQUIPEMENT where id_equipement=$1", [ id ] )
		const etats = client.queryObject( "SELECT date( s.date_observation::timestamp ) as d, e.label FROM EQUIPEMENT.suivi_equipement_etat s INNER JOIN EQUIPEMENT.ETAT_EQUIPEMENT E ON S.fk_etat_equipement = E.id_etat where fk_id_equipement=$1 order by date_observation DESC", [ id ] )

		const associations = client.queryObject( `SELECT 
			case 
				when m.fk_id_appartient_a_hint = 'patrimoine.actif'
				then 'Actif'
				when  m.fk_id_appartient_a_hint = 'patrimoine.groupe_physique'
				then 'Groupe Physique'
				when  m.fk_id_appartient_a_hint = 'patrimoine.logique'
				then 'Groupe Logique'
			end as type_appartenance,
			case 
				when m.fk_id_appartient_a_hint = 'patrimoine.actif'
				then ( select label from patrimoine.actif t where t.id_actif = m.fk_id_appartient_a ) 
				when  m.fk_id_appartient_a_hint = 'patrimoine.groupe_physique'
				then ( select label from patrimoine.groupe_physique t where t.id_groupe_physique = m.fk_id_appartient_a ) 
				when  m.fk_id_appartient_a_hint = 'patrimoine.logique'
				then ( select label from patrimoine.groupe_logique t where t.id_groupe_logique = m.fk_id_appartient_a ) 
			end as label,
		        date( m.ts_date_debut )
		       	FROM EQUIPEMENT.map_equipement_appartenance m where fk_id_equipement=$1`, 
			[ id ] )

		const documents = client.queryObject( "SELECT * FROM document.document where fk_libre=$1 and fk_domaine = $2", [ id, 5 ] )
		

			let aux_data = await Promise.all( [ etats, associations, documents ] )
				.then( ( value ) => { 
					let val = {}

					value.forEach( e => {
						console.log( !!e.rows.length )

						e.query.text.includes ( "suivi_equipement_etat" ) && e.rowCount > 0 
						? val.etats = e.rows 
						: null   

						e.query.text.includes ( "appartient_a" ) && e.rowCount > 0
						? val.associations = e.rows 
						: null   
						
						e.query.text.includes ( "document" ) && e.rowCount > 0 
						? val.documents = e.rows 
						: null   
 
					})
					return val

					// etats : etats.rows.length ? etats.rows : null,
					// associations : associations.rows.length ? associations.rows : null,
					// documents : documents.rows.length ? documents.rows : null 
				})

				client.release()
				console.log( "YO Lindo !", aux_data )

				context.response.body = { aux_data }
	})

	.get( '/equipement/lister-categories', async ( context ) => {
		console.log( 'Route : Catégories Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM EQUIPEMENT.CATEGORIES_EQUIPEMENT" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/equipement/lister-etats', async ( context ) => {
		console.log( 'Route : Etats Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM EQUIPEMENT.ETAT_EQUIPEMENT" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/equipement/lister-periodes-entretient', async ( context ) => {
		console.log( 'Route : Périodes Entretient Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM EQUIPEMENT.PERIODICITE_ENTRETIENT" );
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
		const choixTypeAssociation = b.get( 'choixTypeAssociation' ) 
		const domaine = b.get( 'domaine' ) || 5 // equipement
		const marque= b.get( 'marque' ) 

		const id_etat = !!b.get( 'etat' ) 
			? b.get( 'etat' )
			: null

		const reference = b.get( 'reference' )
		const vendu_par = b.get( 'vendu_par' )
		const numero_serie = b.get( 'numero_serie' )
		const prix_achat = !!b.get( 'prix_achat' ) 
			? b.get( 'prix_achat' ) 
			: null
		
		const date_achat = !!b.get( 'date_achat' ) 
		       	? new Date( b.get( 'date_achat' ) ).toISOString()
			: null

		const date_mise_en_service = !!b.get( 'date_mise_en_service' ) 
			? new Date( b.get( 'date_mise_en_service' )).toISOString()  
			: null 

		const est_entretient_obligatoire = !!b.get( 'est_entretient_obligatoire' ) 
			? b.get( 'est_entretient_obligatoire' ) 
			: false

		const fk_periodicite_entretient = !!b.get( 'fk_periodicite_entretient' ) 
			? b.get( 'fk_periodicite_entretient' ) 
			: null

		const fk_categorie_equipement = !!b.get( 'fk_categorie_equipement' ) 
			? b.get( 'fk_categorie_equipement' ) 
			: 10 // default / Autres

		const note = b.get( 'note' ) 
		const groupes_physiques = b.get( 'groupes_physiques' ) 
		const actif = b.get( 'actif' ) 

		console.log( label )


		try {
			const insert_equipement = await logged_client.queryArray({
			       text: `INSERT INTO EQUIPEMENT.EQUIPEMENT( label, vendu_par, marque, reference, numero_serie, prix_achat, date_achat, date_mise_en_service, est_entretient_obligatoire, fk_periodicite_entretient, note, fk_categorie_equipement ) VALUES ( $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12 ) RETURNING id_equipement `,
			       args: [ label, vendu_par, marque, reference, numero_serie, prix_achat, date_achat, date_mise_en_service, est_entretient_obligatoire, fk_periodicite_entretient, note, fk_categorie_equipement ]
			});

			const last_inserted_equipement = insert_equipement.rows[0][0]
			console.log( 'Equipement : Dernier insert : ' + last_inserted_equipement )

			const equipementEstEnregistre: boolean = true

			if( id_etat ){
				console.log( "Un état est à associer à l'équipement ... " )
				try {
					const insert_etat_suivi = await logged_client.queryArray( `INSERT INTO EQUIPEMENT.SUIVI_EQUIPEMENT_ETAT ( fk_id_equipement, fk_etat_equipement ) VALUES ( $1, $2 ) RETURNING id_suivi`, [ last_inserted_equipement, id_etat ] );
				} catch( e ){
					console.error( e )
				}
			}

			if( associer === "true" ){
				let fk_id_appartient_a; 
				let fk_id_appartient_a_hint;

				console.log( "L'équipement est à associer" )
				try {
					switch( choixTypeAssociation ) {
						case 'Actif' : 
							console.log( "à un actif" )
							fk_id_appartient_a = actif.split(',')
							fk_id_appartient_a_hint = 'patrimoine.actif'
							break;
						case 'GP' : 
							console.log( "à un groupe physique" )
							fk_id_appartient_a = groupes_physiques.split(',')
							fk_id_appartient_a_hint = 'patrimone.groupe_physique'
							break;
					}
					console.log( fk_id_appartient_a, fk_id_appartient_a_hint )
					
					fk_id_appartient_a.forEach( async ( e, i, a ) => {
									 
						await logged_client.queryArray( `INSERT INTO EQUIPEMENT.MAP_EQUIPEMENT_APPARTENANCE ( fk_id_equipement, fk_id_appartient_a, fk_id_appartient_a_hint ) VALUES ( $1, $2, $3 )`, [ last_inserted_equipement, e, fk_id_appartient_a_hint ] );

					console.log( "L'équipement" + i + "( " + e + " )" + "est associé " + "au " + fk_id_appartient_a_hint )
					} )
				} catch( e ){
					console.error( e )
				}
			} else {
				console.log( '! Ne pas Associer' )
			}

			const documents = [ ...b.entries()].filter( k => k[0].startsWith( 'file_' ) )
			if( documents.length ){
				console.log( 'DOCUMENTS : ', documents )

				// Extraction des types de document ...
				documents.forEach( ( e, i ) => {
					console.log( "e : ", e, "i : ", i )
					e.push( b.get( e[ 1 ].name ) )
				})
				console.log( documents )
				//
				// 1 - ecriture sur disque
				const docmentsSontEnregistres: boolean = await ajouterDocuments( COMPTE, domaine, documents, last_inserted_equipement )

			} else {
				console.log( `Objet métier : ${domaine} : pas de Documents envoyés` )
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
	console.log( "Equipement ID : ", id )

	try {
		const tx = logged_client.createTransaction( "suppression_equipement", {
			isolation_level: "repeatable_read"
		})
		await tx.begin()

		// !! : first to store documents ID ...
		const documents = await tx.queryArray( "select chemin from document.document where fk_domaine=$1 and fk_libre=$2", [ 5, id ] );
		console.dir( documents )

			console.log( "Delete from LOCATION.LOCATAIRE" )
			const sup = await tx.queryArray( "DELETE FROM LOCATION.LOCATAIRE WHERE id_locataire=$1 RETURNING id_locataire", [ id ] );

			console.log( "Delete from DOCUMENT.DOCUMENT( les documents du locataire )" )
			const sup_files = await tx.queryArray( "DELETE FROM DOCUMENT.DOCUMENT WHERE fk_domaine = $1 and fk_libre=$2 RETURNING id_document", [ 4, id ] );

			console.log( "Delete FILES ... for EQUIPEMENT : ", id, documents )
			documents.rows.length > 0 ? supprimerDocuments( documents.rows.flat( Infinity ) ) : null

			await tx.commit()
		} catch( e ){
			console.log( e )
			context.response.body = "ERROR - Suppression Equipement impossible"
		}

		context.response.body = {}
	})


/*
 * Schema Equipement )
 * EQUIPEMENT 
 *
 *
 */
router
	.get( '/equipement/lister', async ( context ) => {
		console.log( 'Route : Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT e.*, c.id_categorie, c.label as label_categorie FROM EQUIPEMENT.EQUIPEMENT e INNER JOIN equipement.categories_equipement c ON e.fk_categorie_equipement = c.id_categorie;" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/equipement/lister/:id', async ( context ) => {
		console.log( 'Route : Equipement Lister Détails' )

		let id = await context.params.id
		console.log( id )

		let client = await pooler_client.connect()

		// const eq_details = client.queryObject( "SELECT * FROM EQUIPEMENT.EQUIPEMENT where id_equipement=$1", [ id ] )
		const etats = client.queryObject( "SELECT date( s.date_observation::timestamp ) as d, e.label FROM EQUIPEMENT.suivi_equipement_etat s INNER JOIN EQUIPEMENT.ETAT_EQUIPEMENT E ON S.fk_etat_equipement = E.id_etat where fk_id_equipement=$1 order by date_observation DESC", [ id ] )

		const associations = client.queryObject( `SELECT 
			case 
				when m.fk_id_appartient_a_hint = 'patrimoine.actif'
				then 'Actif'
				when  m.fk_id_appartient_a_hint = 'patrimoine.groupe_physique'
				then 'Groupe Physique'
				when  m.fk_id_appartient_a_hint = 'patrimoine.logique'
				then 'Groupe Logique'
			end as type_appartenance,
			case 
				when m.fk_id_appartient_a_hint = 'patrimoine.actif'
				then ( select label from patrimoine.actif t where t.id_actif = m.fk_id_appartient_a ) 
				when  m.fk_id_appartient_a_hint = 'patrimoine.groupe_physique'
				then ( select label from patrimoine.groupe_physique t where t.id_groupe_physique = m.fk_id_appartient_a ) 
				when  m.fk_id_appartient_a_hint = 'patrimoine.logique'
				then ( select label from patrimoine.groupe_logique t where t.id_groupe_logique = m.fk_id_appartient_a ) 
			end as label,
		        date( m.ts_date_debut )
		       	FROM EQUIPEMENT.map_equipement_appartenance m where fk_id_equipement=$1`, 
			[ id ] )

		const documents = client.queryObject( "SELECT * FROM document.document where fk_libre=$1 and fk_domaine = $2", [ id, 5 ] )
		

			let aux_data = await Promise.all( [ etats, associations, documents ] )
				.then( ( value ) => { 
					let val = {}

					value.forEach( e => {
						console.log( !!e.rows.length )

						e.query.text.includes ( "suivi_equipement_etat" ) && e.rowCount > 0 
						? val.etats = e.rows 
						: null   

						e.query.text.includes ( "appartient_a" ) && e.rowCount > 0
						? val.associations = e.rows 
						: null   
						
						e.query.text.includes ( "document" ) && e.rowCount > 0 
						? val.documents = e.rows 
						: null   
 
					})
					return val

					// etats : etats.rows.length ? etats.rows : null,
					// associations : associations.rows.length ? associations.rows : null,
					// documents : documents.rows.length ? documents.rows : null 
				})

				client.release()
				console.log( "YO Lindo !", aux_data )

				context.response.body = { aux_data }
	})

	.get( '/equipement/lister-categories', async ( context ) => {
		console.log( 'Route : Catégories Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM EQUIPEMENT.CATEGORIES_EQUIPEMENT" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/equipement/lister-etats', async ( context ) => {
		console.log( 'Route : Etats Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM EQUIPEMENT.ETAT_EQUIPEMENT" );
		console.log( list_result )
		context.response.body = { rows: list_result.rows }
	})

	.get( '/equipement/lister-periodes-entretient', async ( context ) => {
		console.log( 'Route : Périodes Entretient Equipement Lister' )

		const list_result = await logged_client.queryObject( "SELECT * FROM EQUIPEMENT.PERIODICITE_ENTRETIENT" );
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
		const choixTypeAssociation = b.get( 'choixTypeAssociation' ) 
		const domaine = b.get( 'domaine' ) || 5 // equipement
		const marque= b.get( 'marque' ) 

		const id_etat = !!b.get( 'etat' ) 
			? b.get( 'etat' )
			: null

		const reference = b.get( 'reference' )
		const vendu_par = b.get( 'vendu_par' )
		const numero_serie = b.get( 'numero_serie' )
		const prix_achat = !!b.get( 'prix_achat' ) 
			? b.get( 'prix_achat' ) 
			: null
		
		const date_achat = !!b.get( 'date_achat' ) 
		       	? new Date( b.get( 'date_achat' ) ).toISOString()
			: null

		const date_mise_en_service = !!b.get( 'date_mise_en_service' ) 
			? new Date( b.get( 'date_mise_en_service' )).toISOString()  
			: null 

		const est_entretient_obligatoire = !!b.get( 'est_entretient_obligatoire' ) 
			? b.get( 'est_entretient_obligatoire' ) 
			: false

		const fk_periodicite_entretient = !!b.get( 'fk_periodicite_entretient' ) 
			? b.get( 'fk_periodicite_entretient' ) 
			: null

		const fk_categorie_equipement = !!b.get( 'fk_categorie_equipement' ) 
			? b.get( 'fk_categorie_equipement' ) 
			: 10 // default / Autres

		const note = b.get( 'note' ) 
		const groupes_physiques = b.get( 'groupes_physiques' ) 
		const actif = b.get( 'actif' ) 

		console.log( label )


		try {
			const insert_equipement = await logged_client.queryArray({
			       text: `INSERT INTO EQUIPEMENT.EQUIPEMENT( label, vendu_par, marque, reference, numero_serie, prix_achat, date_achat, date_mise_en_service, est_entretient_obligatoire, fk_periodicite_entretient, note, fk_categorie_equipement ) VALUES ( $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12 ) RETURNING id_equipement `,
			       args: [ label, vendu_par, marque, reference, numero_serie, prix_achat, date_achat, date_mise_en_service, est_entretient_obligatoire, fk_periodicite_entretient, note, fk_categorie_equipement ]
			});

			const last_inserted_equipement = insert_equipement.rows[0][0]
			console.log( 'Equipement : Dernier insert : ' + last_inserted_equipement )

			const equipementEstEnregistre: boolean = true

			if( id_etat ){
				console.log( "Un état est à associer à l'équipement ... " )
				try {
					const insert_etat_suivi = await logged_client.queryArray( `INSERT INTO EQUIPEMENT.SUIVI_EQUIPEMENT_ETAT ( fk_id_equipement, fk_etat_equipement ) VALUES ( $1, $2 ) RETURNING id_suivi`, [ last_inserted_equipement, id_etat ] );
				} catch( e ){
					console.error( e )
				}
			}

			if( associer === "true" ){
				let fk_id_appartient_a; 
				let fk_id_appartient_a_hint;

				console.log( "L'équipement est à associer" )
				try {
					switch( choixTypeAssociation ) {
						case 'Actif' : 
							console.log( "à un actif" )
							fk_id_appartient_a = actif.split(',')
							fk_id_appartient_a_hint = 'patrimoine.actif'
							break;
						case 'GP' : 
							console.log( "à un groupe physique" )
							fk_id_appartient_a = groupes_physiques.split(',')
							fk_id_appartient_a_hint = 'patrimone.groupe_physique'
							break;
					}
					console.log( fk_id_appartient_a, fk_id_appartient_a_hint )
					
					fk_id_appartient_a.forEach( async ( e, i, a ) => {
									 
						await logged_client.queryArray( `INSERT INTO EQUIPEMENT.MAP_EQUIPEMENT_APPARTENANCE ( fk_id_equipement, fk_id_appartient_a, fk_id_appartient_a_hint ) VALUES ( $1, $2, $3 )`, [ last_inserted_equipement, e, fk_id_appartient_a_hint ] );

					console.log( "L'équipement" + i + "( " + e + " )" + "est associé " + "au " + fk_id_appartient_a_hint )
					} )
				} catch( e ){
					console.error( e )
				}
			} else {
				console.log( '! Ne pas Associer' )
			}

			const documents = [ ...b.entries()].filter( k => k[0].startsWith( 'file_' ) )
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
	console.log( "Equipement ID : ", id )

	try {
		const tx = logged_client.createTransaction( "suppression_equipement", {
			isolation_level: "repeatable_read"
		})
		await tx.begin()

		// !! : first to store documents ID ...
		const documents = await tx.queryArray( "select chemin from document.document where fk_domaine=$1 and fk_libre=$2", [ 5, id ] );
		console.dir( documents )

		console.log( "Delete from EQUIPEMENT.MAP_EQUIPEMENT_APPARTENANCE ( rattachement de l'équipement )" )
		const sup_map = await tx.queryArray( "DELETE FROM EQUIPEMENT.MAP_EQUIPEMENT_APPARTENANCE WHERE fk_id_equipement=$1 RETURNING fk_id_equipement", [ id ] );

		console.log( "Delete from EQUIPEMENT.SUIVI_EQUIPEMENT_ETAT ( enregistrement liés à l'état de l'équipement )" )
		const sup_etat = await tx.queryArray( "DELETE FROM EQUIPEMENT.SUIVI_EQUIPEMENT_ETAT WHERE fk_id_equipement=$1 RETURNING fk_id_equipement", [ id ] );

		console.log( "Delete from EQUIPEMENT.EQUIPEMENT ( l'équipement en tant que tel )" )
		const sup = await tx.queryArray( "DELETE FROM EQUIPEMENT.EQUIPEMENT WHERE id_equipement=$1 RETURNING id_equipement", [ id ] );

		console.log( "Delete from DOCUMENT.DOCUMENT( les documents liés à l'équipement )" )
		const sup_files = await tx.queryArray( "DELETE FROM DOCUMENT.DOCUMENT WHERE fk_domaine = $1 and fk_libre=$2 RETURNING id_document", [ 5, id ] );

		console.log( "Delete FILES ... for EQUIPEMENT : ", id, documents )
		documents.rows.length > 0 ? supprimerDocuments( documents.rows.flat( Infinity ) ) : null

		await tx.commit()

		console.log( sup_map )
		console.log( sup_etat )
		console.log( sup_files )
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
async function ajouterDocuments( compte, domaine, documents, id_domaine ): boolean {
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
						// on supprime les espaces dans le nom
						let filename = e[1].name,
							poid = e[1].size,
							basename = e[1].name.split( '.' ) [ 0 ],
							extension = e[1].name.split( '.' )[ 1 ]
						
						// à un moment de la chaîne de traitement, les outils 'quotent' le fichier ...
						// pb si le nom fichier contient nativement une quote ... 
						filename.startsWith( "'" ) 
					       		? filename = filename.slice( 1 ) 
							: null

						filename.endsWith( "'" ) 
					       		? filename = filename.slice( -1 ) 
							: null

						// on supprime les caractères problématiques( ' " ( ) \ espace )
						filename = filename.replace( /[\\'"\(\)]/g, '' )

						let path_compte = env.path_ged + '/' + compte 
						let chemin = path_compte + '/' + domaine + '/' + filename

						console.log( "1.1 - FS Ops : Copie du fichier : " + chemin )
						const data = await new Uint8Array ( evt.target.result )
						await Deno.writeFile( chemin, data ) ;

						console.log( "1.2 - FS Ops : Nettoyage des noms : " + chemin )
						epurerNomDocument( path_compte, domaine )

						console.log( "2 - DB Ops : Enregistrement du fichier : " + chemin )
						const insert_documents = await logged_client.queryArray({
							text: `INSERT INTO DOCUMENT.DOCUMENT ( fk_domaine, fk_libre, fk_type_document, label, chemin, basename, extension, poid ) VALUES ( $1, $2, $3, $4, $5, $6, $7, $8 )`,
							args: [ domaine, id_domaine, e[2], filename, chemin, basename, extension, poid ]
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

function supprimerDocuments( documents ): boolean {
	console.log( "FUNCTION : Debut : Supprimer Documents" )
	console.dir( documents )

	documents.forEach( async ( e, i, a ) => {
		try {
			console.log( e, i, a )
			await Deno.remove( e )
		} catch(e) {
			console.log( "ERROR REMOVING FILES : ", e )
		}
	})

	console.log( "FUNCTION : Fin : Supprimer Documents" )
}

async function epurerNomDocument( path_compte , domaine ): void {
	console.log( "FUNCTION : Epurer Nom Document" )

	let p = path_compte + '/' + domaine

	for await ( const dirEntry of Deno.readDir( p ) ){
		console.log( dirEntry )
	}

}

app.use( router.routes() )
app.use( router.allowedMethods() )

//
await app.listen( { port: 7000 } )
