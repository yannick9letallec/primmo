// DENO STD LIBS
import * as path from "jsr:@std/path";
// OAK
import { Application, Router, ServerSentEvent, send } from "@oak/oak"
// PG Driver ( coristic )
import { Client } from "npm:pg";
// Template Engine ( Deno compatible )
import { Eta } from "jsr:@bgub/eta";
// local app
import { jwt_generate, jwt_verify, jwtAuth_menage, defineMenageUser, executeSQL, ecrire_fichiers_sur_disque, getMenageBesoins, getFileType } from "./helpers.ts";

const html_title_fe = "PRIMMO | Gestion Locative",
	html_title_menage = "PRIMMO | Gestion Ménage & Hygiène",
	jsPath = "/assets/libs",
	cssPath = "/assets/styles",
	iconsPath = "/assets/icons/bootstrap-icons",
	documentPath = './documents_uploaded/',
	port = 9000,
	eta = new Eta({ 
		views: import.meta.dirname + "/" + "templates",
		debug: true,
	})

const year = new Date().getFullYear()

let base_data 
function setBaseData(){
	base_data = { html_title_menage, year }
}
setBaseData()

const app = new Application()

let event;

// TODO : refacto Notification
// 	1 - connect to primmo_hub > check rights
// 	2 - if ok 
// 		> connect to primmo_{account}
// 		> disconnect primmo_hub
// 		> listen {channel }
// 		> 
const pg_hub = new Client ( {
  host: "127.0.0.1",
  port: 5432,
  database: "primmo_hub",
  user: "primmo_hub_user",
  password: "=;nJt`~L5Lz8<4B",
} );
await pg_hub.connect();

// Listening to PG Channels
await pg_hub.query( 'listen menage' );

const router_menage = new Router( { prefix: '/menage' } )

router_menage.use( async ( ctx, next ) => {
	console.log( "---------- STATE FACTORY -----------------" )
	console.log( ctx.matched )

	ctx.state.pg_hub = pg_hub
	ctx.state.eta = eta
	ctx.state.base_data = base_data 

	await next()
})
router_menage.use( jwtAuth_menage )
router_menage.use( defineMenageUser )
router_menage
	.get( "/", async ( ctx ) => {
		console.log( "::::::::::::::::::::::::::: base path ' / ' " )

		let { login } = ctx.state.jwt_payload,
			{ pg_menage } = ctx.state,
			sql, res

		console.log( ':::::::::::::::::::::::::::', login )

		// get user info
		sql = { text: `select id_personas, nom, prenom, lieu, id_actif, label_actif, id_menage_domaine, label_menage_domaine, note_menage_domaine from menage.menage_get_user_infos( $1 )`,
			values: [ login ],
		}
		// t( lieu TEXT, nom TEXT, prenom TEXT, id_actif int, date_entree date, label_actif TEXT, total_provisions_reglees NUMERIC, nb_regul int, id_menage_domaine int, label_menage_domaine text, note_menage_domaine text )`,

		res = await executeSQL( sql, pg_menage )
		base_data.user_info = res[ 0 ]

		console.log( '1 : ___________________________' )
		console.dir( res[ 0 ])
		console.dir( base_data.user_info )

		// EXIT if any of user info values is null
		if( Object.values( base_data.user_info ).some( ( u ) => u === null ) ){
			// RESPONSE
			console.log( 'PB OCCURED' )
			return ctx.response.body = '[ ERROR ] PRIMMO - Un PB est survenu, merci de prévenir votre administrateur'
		}

		// get colocataires info
		sql = { text: `select (t.colocataire_info).*, t.id_domaine_menage, t.label_domaine_menage, t.note_domaine_menage from menage.menage_get_colocataires_presents( $1 ) as t`,
			values: [ base_data.user_info.id_personas ],
		}

		base_data.user_info.colocataires= await executeSQL( sql, pg_menage )

		console.log( '2 : ___________________________' )
		console.dir( base_data.user_info.colocataires )

		
		// t( lieu TEXT, nom TEXT, prenom TEXT, id_actif int, date_entree date, label_actif TEXT, total_provisions_reglees NUMERIC, nb_regul int, id_menage_domaine int, label_menage_domaine text, note_menage_domaine text )`,
		return ctx.response.body = eta.render( "menage_index.eta", base_data )
	})
	.get( "/proprete", async ( ctx ) => {
		console.log( '[ ROUTE ] : /proprete' )
		return ctx.response.body = eta.render( "menage_proprete.eta", base_data )
	})
	.get( "/menage_lister_point", async ( ctx ) => {
		console.log( '[ ROUTE ] : /menage_lister_point' )

		let { login } = ctx.state.jwt_payload,
			{ pg_menage } = ctx.state,
			sql = { text: `select (t.details).*, t.nom_prenom, t.est_reaction_attendue, t.nb_reaction_actuel, t.nb_reaction_attendus from menage.menage_lister_point( $1 ) as t`,
				values: [ login ],
			}

		base_data.menage_list = await executeSQL( sql, pg_menage )
		base_data.listing_title = 'HISTORIQUE DES COUPS DE PROPRE'
		base_data.listing_type = 'point'
		base_data.url_detail = 'menage_detail_point'

		console.dir( base_data.points_menage_list )

		return ctx.response.body = eta.render( "menage_listing.eta", base_data )
	})
	.get( "/menage_detail_point/:id_point", async ( ctx ) => {
		console.log( '[ ROUTE ] : /menage_detail_point' )

		let id_point = ctx.params.id_point,
			est_reaction_attendue = ctx.request.url.searchParams.get( 'est_reaction_attendue' ),
			nb_reaction_actuel = ctx.request.url.searchParams.get( 'nb_reaction_actuel' ),
			nb_reaction_attendus = ctx.request.url.searchParams.get( 'nb_reaction_attendus' ),
			{ login } = ctx.state.jwt_payload,
			{ pg_menage } = ctx.state,
			sql = { text: `select  ( details ).*, nom_prenom, chambre, documents from menage.detail_point_menage( $1 )`,
				values: [ id_point ],
			},
			menage_details = await executeSQL( sql, pg_menage )
			
			sql = { text: 'select * from menage.menage_point_obtenir_reaction( $1 )', 
				values: [ id_point ]
			}
			const reactions_list = await executeSQL( sql, pg_menage )
			console.dir( reactions_list )

		base_data = {
			...base_data,
			detail_title: 'DETAIL COUPS DE PROPRE',
			detail_type: 'point',
			est_reaction_attendue,
			nb_reaction_actuel,
			nb_reaction_attendus,
			menage_details: menage_details[ 0 ],
			reactions_list,
			getFileType: getFileType
		}
		
		console.dir( base_data.menage_details )

		return ctx.response.body = await eta.renderAsync( "menage_details.eta", base_data )
	})
	.get( "/menage_reagir/:id_point", async ( ctx ) => {
		console.log( '[ ROUTE ] : /menage_reagir/:id_point' )

		const id_point = ctx.params.id_point,
			{ pg_menage } = ctx.state,
			reaction_mood = ctx.request.url.searchParams.get( 'reaction_mood' ),
			reaction_note = ctx.request.url.searchParams.get( 'reaction_note' ),
			id_personas = base_data.user_info.id_personas

			try {
				const sql = { 'text': 'select menage.menage_point_enregistrer_reaction( $1, $2, $3, $4 );',
					'values': [ reaction_mood, id_personas, id_point, reaction_note ]
				}
				await executeSQL( sql, pg_menage )

				return ctx.response.body = `<div id='notification_body' 
						hx-on::load="afficherNotification( { msg : '[ OK ] Votre réaction a bien été enregistrée.' } ); 
							document.getElementById( 'menage_reactions_des_tiers' ).classList.toggle( 'hidden' );">
					</div>`
						
			} catch( e ){
				console.dir( e )
				return ctx.response.body = `<div id='notification_body' hx-on::load="afficherNotification( { msg : '[ KO ] Une erreur est survenue lors de l'enregistrement de Votre réaction.' } )"></div>`
			}	
	})
	.get( "/menage_get_lister_besoin_pour_select", async ( ctx ) => {
		console.log( '[ ROUTE ] : /menage_get_lister_besoin_pour_select' )

		const { pg_menage, base_data } = ctx.state

		base_data.menage_besoin_ouvert = await getMenageBesoins( pg_menage, base_data.user_info.login )
		console.dir( base_data.menage_besoin_ouvert )

		return ctx.response.body = eta.render( 'menage_partial_besoin_listing_pour_select.eta', base_data)
	})
	.get( "/menage_lister_besoin", async ( ctx ) => {
		console.log( '[ ROUTE ] : /menage_lister_besoin' )

		let { login } = ctx.state.jwt_payload,
			{ pg_menage } = ctx.state,
			sql = { text: `select (t.mb).*, besoin_fait_par from menage.lister_menage_besoin( $1 ) as t`,
				values: [ login ], 
			}

		base_data = {
			...base_data,
			menage_list: await executeSQL( sql, pg_menage ),
			listing_title: 'HISTORIQUE DES BESOINS',
			listing_type: 'besoin',
			url_detail: 'menage_detail_besoin',
		}

		console.dir( base_data )

		return ctx.response.body = eta.render( "menage_listing.eta", base_data )
	})
	.get( "/menage_detail_besoin/:id_besoin", async ( ctx ) => {
		console.log( '[ ROUTE ] : /menage_detail_besoin' )

		let id_besoin = ctx.params.id_besoin,
			{ login } = ctx.state.jwt_payload,
			{ pg_menage } = ctx.state,
			sql = { text: `select  ( details ).*, nom_prenom, chambre, documents from menage.detail_menage_besoin( $1 )`,
				values: [ id_besoin ],
			}

		base_data.detail_title = 'DETAIL COUP DE PROPRE DEMANDE'
		base_data.detail_type = 'besoin'
		base_data.menage_details = await executeSQL( sql, pg_menage )
		base_data.menage_details = base_data.menage_details[ 0 ] 
		console.dir( base_data.menage_details )

		return ctx.response.body = eta.render( "menage_details.eta", base_data )
	})
	.get( "/consommable", async ( ctx ) => {
		console.log( '[ ROUTE ] : /consommable' )
		return ctx.response.body = eta.render( "menage_consommable.eta", base_data )
	})
	.get( "/logout", async ( ctx ) => {
		console.log( 'LOGOUT' )

		setBaseData()

		await ctx.cookies.delete( 'auth_token' )
		ctx.response.headers.set('HX-redirect', '/menage')
		// return  ctx.response.body = eta.render( "menage_login.eta", base_data )
	})
	.post( "/login_submit", async ( ctx ) => {
		let res, sql, values, session_id, db_name, initial_payload

		console.log( '### \n ### \n ###' )
		const form = await ctx.request.body.formData()
		const login = form.get( 'log' )
		const mdp = form.get( 'mdp' )
		console.log( form, login, mdp )

		let authentified = false
		
		sql = { text: 'select authentification( $1, $2, $3 )',
			values: [ 'menage', login, mdp ]
		}

		try {
			res = await pg_hub.query( sql )
		} catch( e ) {
			console.log( '[ ERROR ] : ' + e )
		}

		console.log( '------ :: ', res.rows[0], '-' ) 
		authentified = res.rows[ 0 ].authentification 


		// with htmx response type alter swapping target ( 
		// 	- auth ko = msg
		// 	- auth ok = reload body 
		if ( authentified ) { 
			sql = { text: 'select session_id, db_name from menage_creer_session( $1 ) limit 1',
				values: [ login ]
			}

			try {
				res = await pg_hub.query( sql )
				console.log( '////////////////////------' );
				console.dir( res );

				( { session_id, db_name } = res.rows[ 0 ] ) 

				console.log( '[ OK ] : Session créee pour le user : ', login, ', session_id : ', session_id, ', db_name : ', db_name )
			} catch( e ) {
				console.log( '[ERROR] : ' + e )
			}

			initial_payload = {
				login, 
				mdp, 
				session_id, 
				db_name 
			}
			const { key, jwt }  = await jwt_generate( initial_payload ) 

			console.log( 'key : >> ', key, ', jwt : >> ', jwt, ', session_id : ', session_id  )

			ctx.response.headers.set(
  				"Set-Cookie",
				`auth_token=${jwt}; HttpOnly; Secure; SameSite=Strict; Path=/`
			)
			ctx.response.headers.set('HX-redirect', '/menage')
		} else {
			ctx.response.headers.set('HX-retarget', '#form_msg')
			ctx.response.headers.set('HX-push-url', '/menage')
			ctx.response.body = "<p> Aucun utilisateur trouvé </p>"
		}
	})
	.get( "/mdp_envoi", ( ctx ) => {
		// TODO :: si l'email existe, récupérer le mdp definit pour le bien en colocation et l'envoyer par email ...
		// Intégration BDD ...
		console.dir( ctx )
		ctx.response.body = eta.render( "menage_mdp_envoi.eta", base_data )
	})
	.get( "/mdp_reset", ( ctx ) => {
		// TODO :: si l'email existe, récupérer le mdp definit pour le bien en colocation et l'envoyer par email ...
		// Intégration BDD ...
		console.dir( ctx )
		ctx.response.body = eta.render( "menage_mdp_reset.eta", base_data )
	})
	.post( "/mdp_reset", ( ctx ) => {
		// TODO :: si l'email existe, récupérer le mdp definit pour le bien en colocation et l'envoyer par email ...
		// Intégration BDD ...
		console.dir( ctx )
		// gérer le changement en BDD et le retour UX
	})
	.post("/creer_point_submit", async ( ctx: Context ) => {
		console.log( 'FORM CREER POINT') 

		try {
			const { login } = ctx.state.jwt_payload 

			console.log( login )

			const form = await ctx.request.body.formData()

			const date = form.get( 'date' ),
				titre = form.get( 'titre' ),
				description = form.get( 'description' ),
				files = form.getAll( 'files' ),
				besoins = form.getAll( 'besoins_a_cloturer' ),
				{ pg_menage } = ctx.state

			console.dir( form )
			console.dir( files )

			// les documents sont stockes par id_location
			let sql = { text: 'select menage.obtenir_location_depuis_email_utilisateur( $1 )',
				values: [ login ] 
			}

			let res = await executeSQL( sql, pg_menage ),
				fk_location = res[ 0 ].obtenir_location_depuis_email_utilisateur
			
			console.log( login, date, titre, description, res )

			const dest_path = documentPath + fk_location + '/'

			await Deno.mkdir( dest_path, { recursive: true } )
			console.log( 'DEST PATH', dest_path )

			// debut copie des fichiers
			let document_str = await ecrire_fichiers_sur_disque( files, dest_path )
			console.log( 'DOCUMENT_STR', document_str )

			sql = { text: "select menage.inserer_point_menage( $1, $2, $3, $4, $5, $6 )",
				values: [ fk_location, titre, date, description, document_str, besoins ] 
			}
			res = await executeSQL( sql, pg_menage )

			ctx.response.body = "<div style='padding-top: 10px;'> Merci de votre participation ! </div>"


			// document.getElementById( 'fermer_popup' ).dispatchEvent( new Event( 'click', { 'buuble': true } )
		} catch( e ){
			ctx.response.body = "<div style='padding-top: 10px;'> Opus ! Une Erreur est survenue. <br /> " + e + "</div>"
		}
	})
	// dead route
	.post("/form_creer_point_validate", async ( ctx: Context ) => {
		console.dir( ctx )
		const form = await ctx.request.body.formData()
		const d = form.get( 'point_menage_date' )

		let now = new Date(),
			now_worked = new Date( now.setHours( '01', '00', '00', '0000' ) ),
			date_point = new Date( d )

		console.log( d, now, now_worked, date_point )

		if( date_point < now ) {
			console.log( 'ERROR' )
			const msg = 'La date ne peut être antérieure à la date courante'
			ctx.response.body = "<div id='date_error_msg' hx-swap-oob='true'> " + msg + "</div>"
		} else {
			console.log( 'OK' )
			ctx.response.body = "<div id='date_error_msg' hx-swap-oob='true'></div>"
		}
	})
	.post("/menage_besoin_submit", async ( ctx: Context ) => {
		console.log( 'FORM SOULEVER POINT' )

		try {
			const { login } = ctx.state.jwt_payload 

			console.log( login )

			const form = await ctx.request.body.formData(),
				titre = form.get( 'titre' ),
				description = form.get( 'description' ),
				files = form.getAll( 'files' ),
				{ pg_menage } = ctx.state

			let sql = { text: 'select menage.obtenir_location_depuis_email_utilisateur( $1 )',
				values: [ login ] 
			}

			let res = await executeSQL( sql, pg_menage ),
				fk_location = res[ 0 ].obtenir_location_depuis_email_utilisateur
			

			const dest_path = documentPath + fk_location + '/'

			await Deno.mkdir( dest_path, { recursive: true } )

			console.log( login, fk_location, titre, description, res )
			console.log( 'DEST PATH', dest_path )
			console.dir( files )

			// debut copie des fichiers
			let document_str = await ecrire_fichiers_sur_disque( files, dest_path )
			console.log( 'DOCUMENT_STR', document_str )

			sql = { text: "select menage.inserer_menage_besoin( $1, $2, $3, $4 )",
				values: [ fk_location, titre, description, document_str ] 
			}
			console.log( sql )

			await executeSQL( sql, pg_menage )

			ctx.response.body = "<div style='padding-top: 10px;'> Merci de votre participation ! </div>"
		} catch( e ) {
			ctx.response.body = "<div style='padding-top: 10px;'> Opus ! Une Erreur est survenue. <br /> " + e + "</div>"
		}

	})
	.get("/get_user_infos", async ( ctx: Context ) => {
	})
	.get("/sse", async ( ctx: Context ) => {
		console.log( 'Welcome to the SSE route' )
		const target = await ctx.sendEvents()

		pg.on( 'notification', ( msg ) => {
			console.log("🔔 notification:", msg.channel, msg.payload);

			const id = JSON.parse( msg.payload ).id
			const type = JSON.parse( msg.payload ).type 
			const note = JSON.parse( msg.payload ).note

			switch( msg.channel ){
				case "menage" :
					switch( type ){
						case "menage_point_insert" :
							console.log( "SSE TYPE : menage_point_insert" )
							event = new ServerSentEvent( "menage", { data: { id, type, note } } );
							console.log( "target : " )
							console.dir( target )
							console.log( "event : " )
							console.dir( event )
							target.dispatchEvent( event )
							break
						default:
							console.log( "DEFAUKLT SSE TYPE" )
							event = new ServerSentEvent( "menage", { data: { 'test': 'tzst' } } );
							target.dispatchEvent( event )
							break
				}
			}
		})
	})
	.get( "/test", async ( ctx ) => {
		ctx.response.body = '<p> Some Paraph Text </p>'
		// eta.render( "menage_login.eta", { html_title_menage } )
	})
router_menage.use( async () => {
	await pg_menage.release();
})
// <blockquote> This commes from space baby </blockquote>
	

// MIDDLEWARES
app.use( async ( ctx, next ) => {
	console.log( '---------------------------------' )
	console.log( '---------------------------------' )
	console.log( ctx.request.url )
	console.dir( path.basename( ctx.request.url.pathname ) )
	console.dir( ctx.request )
	console.log( '---------------------------------' )
	console.log( '---------------------------------' )

	 const url = ctx.request.url.pathname,
		 basename = path.basename( url ),
		 regexp_is_img = /\.(jpg|jpeg|png|gif|webp|avif|heif|heic|bmp|tiff|tif|apng)$/gi,
		 regexp_is_video = /\.(mp4|m4v|mov|avi|mkv|webm|flv|wmv|mpeg|mpg|3gp|ogv)$/gi;

	console.log( 'basename : ', basename )
	console.log( 'deno cwd : ', Deno.cwd() )

	if( url.endsWith( ".js" ) ){
		await send( ctx, basename, {
			root: Deno.cwd() + jsPath
		})
	} 
	if( url.endsWith( ".css" ) ){
		await send( ctx, basename, {
			root: Deno.cwd() + cssPath
		})
	}
	if( url.endsWith( ".svg" ) ){
		await send( ctx, basename, {
			root: Deno.cwd() + iconsPath
		})
	} 
	if( [ ...url.matchAll( regexp_is_img ) ].length > 0  ){
		console.log( '[ FILE TYPE ] is IMAGE' )

		let start_index = url.indexOf( '/documents_uploaded/' ),
			filePath = url.slice( start_index )

		console.log( 'deno cwd : ', Deno.cwd() )
		console.log( 'filePath : ', filePath )
		console.log( 'full path', Deno.cwd() + filePath )

		await send( ctx, filePath, {
			root: Deno.cwd()
		})
	}

	if( [ ...url.matchAll( regexp_is_video ) ].length > 0  ){
		console.log( '[ FILE TYPE ] is VIDEO' )

		let start_index = url.indexOf( '/documents_uploaded/' ),
			filePath = url.slice( start_index )

		console.log( 'deno cwd : ', Deno.cwd() )
		console.log( 'filePath : ', filePath )
		console.log( 'full path', Deno.cwd() + filePath )

		await send( ctx, filePath, {
			root: Deno.cwd()
		})
	}

	await next();
})
.use( router_menage.routes() ) 
.use( router_menage.allowedMethods() )

app.listen( { port } )
