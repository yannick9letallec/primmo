// DENO STD LIBS
import * as path from "jsr:@std/path";

// OAK
import { Application, Router, ServerSentEvent, send } from "@oak/oak"

// PG Driver ( coristic )
import { Client } from "npm:pg";
// Template Engine ( Deno compatible )
import { Eta } from "jsr:@bgub/eta";
// Static Files
import { serveDir } from "jsr:@std/http/file-server";

// local app
import { jwt_generate, jwtAuth_menage } from "./helpers.ts";



const html_title_fe = "PRIMMO | Gestion Locative"
const html_title_menage = "PRIMMO | Gestion Ménage & Hygiène"
const jsPath = "/assets/libs"
const cssPath = "/assets/styles"
const port = 9000
const eta = new Eta({ views: import.meta.dirname + "/" + "templates" })

const year = new Date().getFullYear()

const base_data = { html_title_menage, year }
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

const router_global = new Router()
router_global
	.get( "/", ( ctx ) => {
		console.dir( ctx )
		ctx.response.body = eta.render( "simple.eta", { name: "Yannicko / Primmo / Immo / Funno", html_title_fe } )
	})
	.get("/info", ( ctx ) => {
		ctx.response.body = eta.render( "info.eta", { info_1: "Hot News 1", info_2 : "Info Cheap Talk 2" } )
	})
	.get("/cibles", ( ctx ) => {
		ctx.response.body = eta.render( "cibles.eta", { cible: "Cibles 1", info_2 : "Info Cheap Talk 2" } )
	})
	.get("/tarifs", ( ctx ) => {
		ctx.response.body = eta.render( "tarifs.eta", { tarif: "Tarif 1", info_2 : "Info Cheap Talk 2" } )
	})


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
router_menage
	.get( "/", async ( ctx ) => {
		ctx.response.body = eta.render( "menage_index.eta", base_data )
	})
	.post( "/login_submit", async ( ctx ) => {
		let res, sql, values, session_id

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
			console.log( '[ERROR] : ' + e )
		}

		console.log( '------ :: ', res.rows[0], '-' ) 
		authentified = res.rows[ 0 ].authentification 

		
		// with htmx response type alter swapping target ( 
		// 	- auth ko = msg
		// 	- auth ok = reload body 
		if ( authentified ) { 
			sql = { text: 'select menage_creer_session( $1 )',
				values: [ login ]
			}
			try {
				res = await pg_hub.query( sql )
				session_id = res.rows[ 0 ].menage_creer_session 

				console.log( '[ OK ] : Session créee pour le user : ', login, ', session_id : ', session_id )
			} catch( e ) {
				console.log( '[ERROR] : ' + e )
			}

			const { key, jwt }  = await jwt_generate( login, mdp, session_id ) 

			console.log( 'key : >> ', key, ', jwt : >> ', jwt, ', session_id : ', session_id  )

			ctx.response.headers.set(
  				"Set-Cookie",
				`auth_token=${jwt}; HttpOnly; Secure; SameSite=Strict; Path=/`
			)
			ctx.response.headers.set('HX-redirect', '/menage')
			ctx.response.body = eta.render( "menage_index.eta", base_data )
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
		/*
		let k = 0
		setInterval( () => {
			event = new ServerSentEvent( "menage", { data: { 'test': 'tzst ' + k } } );
			target.dispatchEvent( event )
			k++
		}, 2500 )
		*/
		// let sse_evt = new ServerSentEvent( 'menage', { data: 'Hello World SSE' } )
		// target.dispatchEvent({ 'menage': { data: 'Hello World SSE' }} )
	       
	       //"<p> Notification Send From Deno / SSE </p>" )
		// Gestion des notifications
	})
	.get( "/test", async ( ctx ) => {
		// Listen to a NOTIFY channel named "events"
		// Poll loop for notifications
		/*
		for await (const notification of pg.notifications()) {
		  console.log("📨 Notification received:", {
		    channel: notification.channel,
		    payload: notification.payload,
		    pid: notification.pid,
		  });
		}
		 */

  // 👉 React here
  // e.g. call a handler, push to websocket, refresh cache, etc.

		ctx.response.body = '<p> Some Paraph Text </p>'
			// eta.render( "menage_login.eta", { html_title_menage } )
	})

// <blockquote> This commes from space baby </blockquote>
	

// MIDDLEWARES
app
	.use( async ( ctx, next ) => {
		console.log( '---------------------------------' )
		console.log( '---------------------------------' )
		console.dir( path.basename( ctx.request.url.pathname ) )
		console.log( '---------------------------------' )
		console.log( '---------------------------------' )
	
		const basename = path.basename( ctx.request.url.pathname ) 
	
		if( ctx.request.url.pathname.endsWith( ".js" ) ){
			await send( ctx, basename, {
				root: Deno.cwd() + jsPath
			});
		}
		if( ctx.request.url.pathname.endsWith( ".css" ) ){
			await send( ctx, basename, {
				root: Deno.cwd() + cssPath
			});
		}
		await next();
})
	.use( router_global.routes() ) 
	.use( router_menage.routes() ) 
	.use( router_global.allowedMethods() )
	.use( router_menage.allowedMethods() )
app.listen( { port } )


